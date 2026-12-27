import AppKit

/// A window that never takes the focus, because the menu bar panel closes when it loses it.
final class AttachedCardWindow: NSPanel {
  init() {
    super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: true)
    isOpaque = false
    backgroundColor = .clear
    hasShadow = true
    isReleasedWhenClosed = false
    hidesOnDeactivate = false
    animationBehavior = .none
  }

  override var canBecomeKey: Bool {
    false
  }
}
