import AppKit
import SwiftUI

/// Keeps a card right below another window: it moves and disappears together with it.
///
/// The card slides out from under that window, and changes its height smoothly when its content does.
@MainActor
final class AttachedCardPresenter<Content: View>: NSObject {
  let window = AttachedCardWindow()

  private let changes = [NSWindow.didResizeNotification, NSWindow.didMoveNotification, NSWindow.didBecomeKeyNotification]
  private let gap: CGFloat
  private let preferredMotion: () -> CardMotion
  private let host: NSHostingController<CardSurface<Content>?>
  private var content: Content
  private weak var parent: NSWindow?
  private var isPresented = false
  private var staysOpen = false

  /// Where the card is, or where it is moving to. There is none while the card is closed or closing.
  private var target: CGRect?

  init(content: Content, gap: CGFloat, motion: @escaping () -> CardMotion = { .preferred }) {
    preferredMotion = motion
    self.content = content
    self.gap = gap
    host = NSHostingController(rootView: nil)
    super.init()
    host.sizingOptions = []
    window.contentView = CardContainerView(content: host.view)
  }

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
      host.rootView = CardSurface(content: content) { [weak self] in self?.update(isAnimated: true) }
    }

    update(isAnimated: true)
  }

  @objc private func followParent() {
    update(isAnimated: false)
  }

  private func update(isAnimated: Bool) {
    guard isPresented
    else {
      return close()
    }

    guard let parent, parent.isVisible || staysOpen
    else {
      return hide()
    }

    if host.rootView == nil {
      show(content, isPresented: true, staysOpen: staysOpen)
      return
    }

    move(to: frame(below: parent), isAnimated: isAnimated)
    order(with: parent)
  }

  /// A child window closes with its parent, so a card that stays open is not one.
  private func order(with parent: NSWindow) {
    window.level = parent.level

    if staysOpen {
      window.parent?.removeChildWindow(window)
      window.orderFront(nil)
    }
    else if window.parent == nil {
      parent.addChildWindow(window, ordered: .below)
    }
  }

  private func move(to frame: CGRect, isAnimated: Bool) {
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

    guard isOpening || (isAnimated && motion.resizes)
    else {
      place(at: frame)
      return
    }

    animate(to: frame, alpha: 1, duration: motion.openingDuration, curve: motion.openingCurve)
  }

  /// Moves the card at once. An animation that is still running would put it back, so a new one without a duration
  /// takes its place.
  private func place(at frame: CGRect) {
    NSAnimationContext.runAnimationGroup { context in
      context.duration = 0
      window.animator().setFrame(frame, display: true)
    }
    window.setFrame(frame, display: true)
  }

  private func close() {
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

  private func hide() {
    target = nil
    host.rootView = nil
    window.parent?.removeChildWindow(window)
    window.orderOut(nil)
  }

  private func animate(to frame: CGRect, alpha: CGFloat, duration: TimeInterval, curve: CAMediaTimingFunction) {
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

  private func finishClosing() {
    // It may have been opened again in the meantime.
    if target == nil {
      hide()
    }
  }

  private func frame(below parent: NSWindow) -> CGRect {
    let size = host.sizeThatFits(in: .zero)
    return CGRect(
      x: parent.frame.midX - size.width / 2,
      y: parent.frame.minY - gap - size.height,
      width: size.width,
      height: size.height,
    )
  }
}
