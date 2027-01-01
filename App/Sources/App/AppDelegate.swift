//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import AppSettings

/// Tells how the app was opened, and makes the panel show in every case.
///
/// System Settings starts the app hidden and without an interface, to show its Focus filter. The icon would then be in
/// the menu bar, but the panel of a hidden app stays invisible.
final class AppDelegate: NSObject, NSApplicationDelegate {
  /// Runs when the user opens the app, also when it is already running.
  var openedByUser: () -> Void = {}

  func applicationDidFinishLaunching(_: Notification) {
    if AppLaunch.isByUser {
      openedByUser()
    }

    NSApplication.shared.setActivationPolicy(.accessory)
    NSApplication.shared.unhideWithoutActivation()
  }

  func applicationShouldHandleReopen(_: NSApplication, hasVisibleWindows _: Bool) -> Bool {
    openedByUser()
    return false
  }
}
