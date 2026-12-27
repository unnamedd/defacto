//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

/// The chosen symbol, with the first letter of the default browser at its bottom right.
struct MenuBarIcon: View {
  let style: IconStyle
  let letter: String?

  var body: some View {
    HStack(alignment: .bottom, spacing: 0.5) {
      style.glyph
        .frame(width: GlyphCanvas.side, height: GlyphCanvas.side)

      if let letter {
        Text(letter)
          .font(.system(size: 10, weight: .heavy, design: .rounded))
          .frame(height: 9)
      }
    }
    .fixedSize()
  }
}
