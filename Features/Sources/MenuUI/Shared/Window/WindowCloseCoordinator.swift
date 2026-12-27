import AppKit

@MainActor
final class WindowCloseCoordinator: NSObject {
  var action: () -> Void

  private static let change = NSWindow.didChangeOcclusionStateNotification
  private weak var window: NSWindow?

  init(action: @escaping () -> Void) {
    self.action = action
  }

  func observe(_ window: NSWindow?) {
    if let previous = self.window {
      NotificationCenter.default.removeObserver(self, name: Self.change, object: previous)
    }

    self.window = window

    if let window {
      NotificationCenter.default.addObserver(self, selector: #selector(visibilityChanged), name: Self.change, object: window)
    }
  }

  @objc private func visibilityChanged() {
    if window?.isVisible == false {
      action()
    }
  }
}
