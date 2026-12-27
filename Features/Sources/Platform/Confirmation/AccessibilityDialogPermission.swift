import AppKit
import ApplicationServices
import Core

/// Checks and requests control of the process that shows the default browser dialog.
///
/// From macOS 27.3 this shows no prompt: asking only lists the app in System Settings, where the user adds it. The check
/// is about that one process, so it passes whether the user allowed control of all apps or only of that one.
public struct AccessibilityDialogPermission: DialogPermission {
  private static let settingsLink = "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"

  public init() {}

  public var isGranted: Bool {
    AXIsProcessTrustedWithOptions(options(isPrompting: false))
  }

  public var dialogOwnerPath: String {
    ConfirmationDialog.ownerPath
  }

  public func request() {
    _ = AXIsProcessTrustedWithOptions(options(isPrompting: true))
  }

  public func openSettings() {
    if let url = URL(string: Self.settingsLink) {
      NSWorkspace.shared.open(url)
    }
  }

  private func options(isPrompting: Bool) -> CFDictionary {
    var options: [String: Any] = ["AXTrustedCheckOptionPrompt": isPrompting]

    if #available(macOS 27.3, *) {
      options[kAXTrustedCheckOptionTargetBundleIdentifier as String] = ConfirmationDialog.ownerIdentifier
    }

    return options as CFDictionary
  }
}
