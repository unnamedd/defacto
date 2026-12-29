//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// Tells who started the app.
@MainActor
public enum AppLaunch {
  /// Whether the user opened the app, and not the login or System Settings.
  ///
  /// Only correct while the app finishes launching, and before it changes its activation policy: System Settings starts
  /// it without an interface.
  public static var isByUser: Bool {
    NSApplication.shared.activationPolicy() != .prohibited && isAtLogin == false
  }

  private static var isAtLogin: Bool {
    NSAppleEventManager.shared().currentAppleEvent?
      .paramDescriptor(forKeyword: AEKeyword(keyAEPropData))?
      .enumCodeValue == OSType(keyAELaunchedAsLogInItem)
  }
}
