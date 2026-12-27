import AppKit
import ApplicationServices

/// The dialog in which macOS asks whether to change the default browser.
@MainActor
struct ConfirmationDialog {
  static let ownerIdentifier = "com.apple.coreservices.uiagent"
  static let ownerPath = "/System/Library/CoreServices/CoreServicesUIAgent.app"

  /// Returns whether the button was found and pressed.
  func press(_ buttons: ConfirmationButtons) -> Bool {
    windows.contains { window in
      let candidates = window.descendants(withRole: kAXButtonRole)

      guard let index = buttons.indexOfNew(in: candidates.map(\.title))
      else {
        return false
      }

      return candidates[index].press()
    }
  }

  private var windows: [AccessibilityElement] {
    NSRunningApplication.runningApplications(withBundleIdentifier: Self.ownerIdentifier)
      .flatMap { AccessibilityElement(processIdentifier: $0.processIdentifier).windows }
  }
}
