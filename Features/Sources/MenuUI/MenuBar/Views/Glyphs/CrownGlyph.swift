//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct CrownGlyph: View {
  private static let crown = Path { path in
    path.move(to: CGPoint(x: 2.6, y: 6.4))
    path.addLine(to: CGPoint(x: 1.6, y: 1.6))
    path.addLine(to: CGPoint(x: 4.7, y: 3.6))
    path.addLine(to: CGPoint(x: 7, y: 0.7))
    path.addLine(to: CGPoint(x: 9.3, y: 3.6))
    path.addLine(to: CGPoint(x: 12.4, y: 1.6))
    path.addLine(to: CGPoint(x: 11.4, y: 6.4))
    path.addQuadCurve(to: CGPoint(x: 2.6, y: 6.4), control: CGPoint(x: 7, y: 5))
    path.closeSubpath()
  }

  let letter: String?

  var body: some View {
    GlyphCanvas(letter: letter) { context in
      context.strokeGlobe(center: CGPoint(x: 7, y: 11.2), radius: 5.2)
      context.cut(Self.crown, lineWidth: 2.4)
      context.fill(Self.crown, with: .foreground)
      context.stroke(Self.crown, with: .foreground, style: StrokeStyle(lineWidth: 0.6, lineJoin: .round))
    }
  }
}
