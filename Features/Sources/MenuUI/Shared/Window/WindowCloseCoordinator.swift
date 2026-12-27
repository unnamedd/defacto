//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

// MARK: - WindowCloseCoordinator

@MainActor
final class WindowCloseCoordinator: NSObject {

  // MARK: - Properties

  var action: () -> Void

  // MARK: - Private Properties

  private static let change = NSWindow.didChangeOcclusionStateNotification
  private weak var window: NSWindow?

  // MARK: - Initializer

  init(action: @escaping () -> Void) {
    self.action = action
  }

  // MARK: - Methods

  func observe(_ window: NSWindow?) {
    if let previous = self.window {
      NotificationCenter.default.removeObserver(self, name: Self.change, object: previous)
    }

    self.window = window

    if let window {
      NotificationCenter.default.addObserver(self, selector: #selector(visibilityChanged), name: Self.change, object: window)
    }
  }
}

// MARK: - Private Methods

private extension WindowCloseCoordinator {
  @objc func visibilityChanged() {
    if window?.isVisible == false {
      action()
    }
  }
}
