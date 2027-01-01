//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension FooterItem {
  /// The ones for Settings, Help and Quit are the same in every Mac app. macOS has none for updates.
  var shortcut: KeyboardShortcut {
    switch self {
    case .quit: KeyboardShortcut("q")
    case .settings: KeyboardShortcut(",")
    case .tips: KeyboardShortcut("?")
    case .update: KeyboardShortcut("u")
    }
  }

  /// The one for Quit is in `QuitCommands`, because macOS would quit without asking.
  var reactsToShortcut: Bool {
    self != .quit
  }
}
