//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A white symbol on a small colored tile, like the ones in System Settings.
struct SymbolTile: View {
  let symbol: Symbol
  let color: Color
  let side: CGFloat

  var body: some View {
    RoundedRectangle(cornerRadius: side * 0.27)
      .fill(color.gradient)
      .frame(width: side, height: side)
      .overlay {
        SymbolIcon(symbol: symbol, side: (side * 0.6).rounded())
          .fontWeight(.semibold)
          .foregroundStyle(.white)
      }
      .accessibilityHidden(true)
  }
}
