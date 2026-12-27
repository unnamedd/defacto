//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A symbol that fills a square and is centered in it to the pixel, also on a display without Retina.
///
/// macOS moves small symbols to whole pixels, which leaves them half a pixel too low. It doesn’t do that to a symbol
/// that is drawn at twice the size and then scaled down.
struct SymbolIcon: View {
  private static let scale: CGFloat = 2

  let symbol: Symbol
  let side: CGFloat

  var body: some View {
    Image(symbol: symbol)
      .resizable()
      .scaledToFit()
      .frame(width: side * Self.scale, height: side * Self.scale)
      .scaleEffect(1 / Self.scale)
      .frame(width: side, height: side)
  }
}
