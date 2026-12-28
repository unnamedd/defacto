//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// An icon that lights up under the pointer. The title is for VoiceOver.
struct IconButton: View {
  let title: LocalizedStringKey
  let symbol: Symbol
  var isSelected = false
  var tint: Color?
  let side: CGFloat
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      SymbolIcon(symbol: symbol, side: side / 2)
        .frame(width: side, height: side)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: isSelected, cornerRadius: 8, tint: tint))
    .accessibilityLabel(title)
  }
}
