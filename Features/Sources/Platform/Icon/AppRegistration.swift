//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import CoreServices

// MARK: - AppRegistration

/// Keeps the app’s Focus filter available after the app changed its own icon.
///
/// The icon is a file inside the app. When macOS notices the change, it no longer trusts the app, and Focus leaves out its
/// filter until the app opens again. So the app registers the change right away, and opens itself once more.
@MainActor
struct AppRegistration {
  let workspace: NSWorkspace

  func renew(_ application: URL) {
    LSRegisterURL(application as CFURL, true)

    let configuration = NSWorkspace.OpenConfiguration()
    configuration.activates = false
    configuration.addsToRecentItems = false
    configuration.appleEvent = .ignored
    workspace.openApplication(at: application, configuration: configuration)
  }
}

// MARK: - Apple Event

private extension NSAppleEventDescriptor {
  /// Nothing handles this event. Without it, macOS would tell the app that someone opened it, and the panel could appear.
  static var ignored: NSAppleEventDescriptor {
    NSAppleEventDescriptor(
      eventClass: AEEventClass(0x4466_6374), // Dfct
      eventID: AEEventID(0x4963_6F6E), // Icon
      targetDescriptor: nil,
      returnID: AEReturnID(kAutoGenerateReturnID),
      transactionID: AETransactionID(kAnyTransactionID),
    )
  }
}
