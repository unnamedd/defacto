//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// Makes the panel show, no matter how the app was started.
///
/// System Settings starts the app hidden and without an interface, to show its Focus filter. The icon would then be in
/// the menu bar, but the panel of a hidden app stays invisible.
final class AppDelegate: NSObject, NSApplicationDelegate {
  func applicationDidFinishLaunching(_: Notification) {
    NSApplication.shared.setActivationPolicy(.accessory)
    NSApplication.shared.unhideWithoutActivation()
  }
}
