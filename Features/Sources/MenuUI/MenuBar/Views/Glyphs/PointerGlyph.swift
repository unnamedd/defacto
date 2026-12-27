//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct PointerGlyph: View {
  private static let pointer = Path { path in
    path.move(to: CGPoint(x: 8.6, y: 8.5))
    path.addLine(to: CGPoint(x: 8.6, y: 16.1))
    path.addLine(to: CGPoint(x: 10.4, y: 14.5))
    path.addLine(to: CGPoint(x: 11.7, y: 17.5))
    path.addLine(to: CGPoint(x: 13.2, y: 16.8))
    path.addLine(to: CGPoint(x: 11.9, y: 13.9))
    path.addLine(to: CGPoint(x: 14.4, y: 13.7))
    path.closeSubpath()
  }

  var body: some View {
    GlyphCanvas { context in
      context.strokeGlobe(center: CGPoint(x: 8, y: 8), radius: 6.4)
      context.cut(Self.pointer, lineWidth: 2.6)
      context.fill(Self.pointer, with: .foreground)
    }
  }
}
