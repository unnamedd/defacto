//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
import SwiftUI

/// Tells the views inside whether the user holds Option. The key can change while the window is closed, so it is read
/// again when the window opens.
struct OptionKeyReader: ViewModifier {
  @State private var isOptionPressed = false

  func body(content: Content) -> some View {
    content
      .environment(\.isOptionPressed, isOptionPressed)
      .onModifierKeysChanged(mask: .option) { _, keys in isOptionPressed = keys.contains(.option) }
      .onWindowVisibilityChange { _ in isOptionPressed = NSEvent.modifierFlags.contains(.option) }
  }
}
