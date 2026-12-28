//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A small icon in the header of a card, with more space to click than it seems.
struct CardHeaderButton: View {
  static let side: CGFloat = 24

  let title: LocalizedStringKey
  let symbol: Symbol
  let color: Color
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      SymbolIcon(symbol: symbol, side: Self.side / 2)
        .frame(width: Self.side, height: Self.side)
    }
    .buttonStyle(ColorButtonStyle(color: color))
    .accessibilityLabel(title)
  }
}
