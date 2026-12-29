//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import SwiftUI

// MARK: - AttachedCardPresenter

/// Keeps a card right below another window: it moves and disappears together with it.
///
/// A card that stays open moves up into the place of that window when it closes, and back below it when it opens.
///
/// The card slides out from under that window. When its content or that window changes its height step by step, the
/// card takes every step at once, so that the gap between the two stays the same.
@MainActor
final class AttachedCardPresenter<Content: View>: NSObject {

  // MARK: - Properties

  let window = AttachedCardWindow()

  // MARK: - Private Properties

  /// The menu bar panel closes when it loses the focus. Its occlusion state also tells, but only a moment later.
  private let changes = [
    NSWindow.didResizeNotification,
    NSWindow.didMoveNotification,
    NSWindow.didBecomeKeyNotification,
    NSWindow.didResignKeyNotification,
    NSWindow.didChangeOcclusionStateNotification,
  ]
  private let gap: CGFloat
  private let placement = CardPlacement()
  private let preferredMotion: () -> CardMotion
  private let host: NSHostingController<CardSurface<Content>?>
  private var content: Content
  private weak var parent: NSWindow?
  private var isPresented = false
  private var staysOpen = false

  /// Where the card is, or where it is moving to. There is none while the card is closed or closing.
  private var target: CGRect?

  // MARK: - Initializer

  init(content: Content, gap: CGFloat, motion: @escaping () -> CardMotion = { .preferred }) {
    preferredMotion = motion
    self.content = content
    self.gap = gap
    host = NSHostingController(rootView: nil)
    super.init()
    host.sizingOptions = []
    window.contentView = CardContainerView(content: host.view)
  }

  // MARK: - Methods

  func attach(to parent: NSWindow?) {
    guard parent !== self.parent
    else {
      return
    }

    detach()
    self.parent = parent

    for name in changes {
      NotificationCenter.default.addObserver(self, selector: #selector(followParent), name: name, object: parent)
    }

    followParent()
  }

  func detach() {
    for name in changes {
      NotificationCenter.default.removeObserver(self, name: name, object: parent)
    }

    hide()
    parent = nil
  }

  func show(_ content: Content, isPresented: Bool, staysOpen: Bool = false) {
    self.content = content
    self.isPresented = isPresented
    self.staysOpen = staysOpen

    // A card that closes keeps its content until it is gone.
    if isPresented {
      host.rootView = CardSurface(content: content, placement: placement) { [weak self] in self?.update() }
    }

    update()
  }

  // MARK: - Notifications

  @objc private func followParent() {
    update()
  }
}

// MARK: - Private Methods

private extension AttachedCardPresenter {

  // MARK: - Placement

  func update() {
    guard isPresented
    else {
      return close()
    }

    // The same panel can be in two windows. Only the card below the open one stays when that one closes.
    guard let parent, parent.isVisible || (staysOpen && window.isVisible)
    else {
      return hide()
    }

    if host.rootView == nil {
      show(content, isPresented: true, staysOpen: staysOpen)
      return
    }

    let isAlone = parent.isVisible == false
    let changesPlace = window.isVisible && isAlone != placement.isAlone
    placement.isAlone = isAlone

    move(to: isAlone ? frame(replacing: parent) : frame(below: parent), isAnimated: changesPlace)
    order(with: parent)
  }

  /// A child window closes with its parent, so a card that stays open is not one.
  func order(with parent: NSWindow) {
    window.level = parent.level

    if staysOpen == false {
      if window.parent == nil {
        parent.addChildWindow(window, ordered: .below)
      }
      return
    }

    window.parent?.removeChildWindow(window)

    if parent.isVisible {
      window.order(.below, relativeTo: parent.windowNumber)
    }
    else {
      window.orderFront(nil)
    }
  }

  func frame(below parent: NSWindow) -> CGRect {
    frame(centeredOn: parent, top: parent.frame.minY - gap)
  }

  func frame(replacing parent: NSWindow) -> CGRect {
    frame(centeredOn: parent, top: parent.frame.maxY)
  }

  func frame(centeredOn parent: NSWindow, top: CGFloat) -> CGRect {
    let size = host.sizeThatFits(in: .zero)
    return CGRect(x: parent.frame.midX - size.width / 2, y: top - size.height, width: size.width, height: size.height)
  }

  // MARK: - Motion

  func move(to frame: CGRect, isAnimated: Bool) {
    guard frame != target
    else {
      return
    }

    let motion = preferredMotion()
    let isOpening = target == nil
    target = frame

    if isOpening, window.isVisible == false {
      window.alphaValue = 0
      place(at: frame.offsetBy(dx: 0, dy: motion.slide))
    }

    guard isOpening || (isAnimated && motion.changesPlace)
    else {
      place(at: frame)
      return
    }

    animate(to: frame, alpha: 1, duration: motion.openingDuration, curve: motion.openingCurve)
  }

  /// Moves the card at once. An animation that is still running would put it back, so a new one without a duration
  /// takes its place.
  func place(at frame: CGRect) {
    NSAnimationContext.runAnimationGroup { context in
      context.duration = 0
      window.animator().setFrame(frame, display: true)
    }
    window.setFrame(frame, display: true)
  }

  func close() {
    guard target != nil
    else {
      return
    }

    let motion = preferredMotion()
    target = nil

    animate(
      to: window.frame.offsetBy(dx: 0, dy: motion.slide / 2),
      alpha: 0,
      duration: motion.closingDuration,
      curve: motion.closingCurve,
    )
  }

  func hide() {
    target = nil
    host.rootView = nil
    window.parent?.removeChildWindow(window)
    window.orderOut(nil)
  }

  func animate(to frame: CGRect, alpha: CGFloat, duration: TimeInterval, curve: CAMediaTimingFunction) {
    NSAnimationContext.runAnimationGroup { context in
      context.duration = duration
      context.timingFunction = curve
      window.animator().setFrame(frame, display: true)
      window.animator().alphaValue = alpha
    } completionHandler: { [weak self] in
      MainActor.assumeIsolated {
        self?.finishClosing()
      }
    }
  }

  func finishClosing() {
    // It may have been opened again in the meantime.
    if target == nil {
      hide()
    }
  }
}
