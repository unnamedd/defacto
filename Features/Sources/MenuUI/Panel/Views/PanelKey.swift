//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A key for something in a card. A card never has the keyboard, so this is in the panel, where nobody sees it.
struct PanelKey: View {
  let title: LocalizedStringKey
  let shortcut: KeyboardShortcut
  let isActive: Bool
  let action: () -> Void

  var body: some View {
    if isActive {
      Button(title, action: action)
        .keyboardShortcut(shortcut)
        .opacity(0)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
  }
}
