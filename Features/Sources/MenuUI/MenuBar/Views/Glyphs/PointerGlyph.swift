//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct PointerGlyph: View {
  private static let pointer = Path { path in
    path.move(to: CGPoint(x: 5.8, y: 7))
    path.addLine(to: CGPoint(x: 5.8, y: 15))
    path.addLine(to: CGPoint(x: 7.6, y: 13.4))
    path.addLine(to: CGPoint(x: 8.9, y: 16.4))
    path.addLine(to: CGPoint(x: 10.4, y: 15.7))
    path.addLine(to: CGPoint(x: 9.1, y: 12.8))
    path.addLine(to: CGPoint(x: 11.6, y: 12.6))
    path.closeSubpath()
  }

  /// The part of the globe between the pointer and the letter, where only specks of it would be left.
  private static let corner = Path(CGRect(x: 9.6, y: 12.2, width: 6, height: 4))

  let letter: String?

  var body: some View {
    GlyphCanvas(letter: letter) { context in
      context.strokeGlobe(center: CGPoint(x: 7.7, y: 8.2), radius: 6.8)

      if letter != nil {
        context.cut(Self.corner, lineWidth: 0)
      }

      context.cut(Self.pointer, lineWidth: 2.6)
      context.fill(Self.pointer, with: .foreground)
    }
  }
}
