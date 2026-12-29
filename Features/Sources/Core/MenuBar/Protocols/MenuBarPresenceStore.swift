//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers whether the user wants the icon in the menu bar.
@MainActor
public protocol MenuBarPresenceStore: AnyObject {
  var isInMenuBar: Bool { get set }
}
