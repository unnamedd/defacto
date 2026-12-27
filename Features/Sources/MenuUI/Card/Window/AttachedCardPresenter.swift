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
  private let host: NSHostingController<CardSurface<Content>?>
  private var content: Content
  private weak var parent: NSWindow?
  private var isPresented = false
  private var staysOpen = false

  /// Where the card is, or where it is moving to. There is none while the card is closed or closing.
  private var target: CGRect?

  init(content: Content, gap: CGFloat) {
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

    let motion = CardMotion.preferred
    let isOpening = target == nil
    target = frame

    if isOpening, window.isVisible == false {
      window.alphaValue = 0
      window.setFrame(frame.offsetBy(dx: 0, dy: motion.slide), display: true)
    }

    guard isOpening || (isAnimated && motion.resizes)
    else {
      window.alphaValue = 1
      window.setFrame(frame, display: true)
      return
    }

    animate(to: frame, alpha: 1, duration: motion.openingDuration, curve: motion.openingCurve)
  }

  private func close() {
    guard target != nil
    else {
      return
    }

    let motion = CardMotion.preferred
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
    Task {
      await NSAnimationContext.runAnimationGroup { context in
        context.duration = duration
        context.timingFunction = curve
        window.animator().setFrame(frame, display: true)
        window.animator().alphaValue = alpha
      }

      // It may have been opened again in the meantime.
      if target == nil {
        hide()
      }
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
