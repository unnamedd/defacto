//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import ApplicationServices

/// The dialog in which macOS asks whether to change the default browser.
@MainActor
struct ConfirmationDialog {

  // MARK: - Properties

  static let ownerIdentifier = "com.apple.coreservices.uiagent"
  static let ownerPath = "/System/Library/CoreServices/CoreServicesUIAgent.app"

  // MARK: - Computed Properties

  private var windows: [AccessibilityElement] {
    NSRunningApplication.runningApplications(withBundleIdentifier: Self.ownerIdentifier)
      .flatMap { AccessibilityElement(processIdentifier: $0.processIdentifier).windows }
  }

  // MARK: - Methods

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
}
