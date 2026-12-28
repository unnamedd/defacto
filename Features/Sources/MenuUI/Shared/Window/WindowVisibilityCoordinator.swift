//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

// MARK: - WindowVisibilityCoordinator

@MainActor
final class WindowVisibilityCoordinator: NSObject {

  // MARK: - Properties

  var action: (Bool) -> Void

  // MARK: - Private Properties

  private static let change = NSWindow.didChangeOcclusionStateNotification
  private weak var window: NSWindow?
  private var isVisible = false

  // MARK: - Initializer

  init(action: @escaping (Bool) -> Void) {
    self.action = action
  }

  // MARK: - Methods

  /// The panel is already open when SwiftUI first creates its views, so that counts as opening too.
  func observe(_ window: NSWindow?) {
    if let previous = self.window {
      NotificationCenter.default.removeObserver(self, name: Self.change, object: previous)
    }

    self.window = window
    isVisible = window?.isVisible == true

    if let window {
      NotificationCenter.default.addObserver(self, selector: #selector(visibilityChanged), name: Self.change, object: window)
    }

    if isVisible {
      action(true)
    }
  }
}

// MARK: - Private Methods

private extension WindowVisibilityCoordinator {
  @objc func visibilityChanged() {
    guard let window, window.isVisible != isVisible
    else {
      return
    }

    isVisible = window.isVisible
    action(isVisible)
  }
}
