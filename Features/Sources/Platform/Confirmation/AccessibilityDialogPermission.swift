//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import ApplicationServices
import Core

// MARK: - AccessibilityDialogPermission

/// Checks and requests control of the process that shows the default browser dialog.
///
/// From macOS 27.3 this shows no prompt: asking only lists the app in System Settings, where the user adds it. The check
/// is about that one process, so it passes whether the user allowed control of all apps or only of that one.
public struct AccessibilityDialogPermission: DialogPermission {

  // MARK: - Private Properties

  private static let settingsLink = "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"

  // MARK: - Computed Properties

  public var isGranted: Bool {
    AXIsProcessTrustedWithOptions(options(isPrompting: false))
  }

  public var dialogOwnerPath: String {
    ConfirmationDialog.ownerPath
  }

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  public func request() {
    _ = AXIsProcessTrustedWithOptions(options(isPrompting: true))
  }

  public func openSettings() {
    if let url = URL(string: Self.settingsLink) {
      NSWorkspace.shared.open(url)
    }
  }
}

// MARK: - Private Methods

private extension AccessibilityDialogPermission {
  func options(isPrompting: Bool) -> CFDictionary {
    var options: [String: Any] = ["AXTrustedCheckOptionPrompt": isPrompting]

    if #available(macOS 27.3, *) {
      options[kAXTrustedCheckOptionTargetBundleIdentifier as String] = ConfirmationDialog.ownerIdentifier
    }

    return options as CFDictionary
  }
}
