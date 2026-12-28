//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension KeyboardShortcut {
  /// The keys as macOS writes them in a menu, such as `⇧⌘G`.
  var symbols: String {
    let names: [(EventModifiers, String)] = [(.control, "⌃"), (.option, "⌥"), (.shift, "⇧"), (.command, "⌘")]
    let pressed = names.filter { modifiers.contains($0.0) }.map(\.1)

    return pressed.joined() + String(key.character).uppercased()
  }
}
