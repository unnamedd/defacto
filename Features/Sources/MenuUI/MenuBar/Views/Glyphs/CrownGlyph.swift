//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct CrownGlyph: View {
  private static let crown = Path { path in
    path.move(to: CGPoint(x: 4.9, y: 6.3))
    path.addLine(to: CGPoint(x: 4, y: 1.9))
    path.addLine(to: CGPoint(x: 6.9, y: 3.7))
    path.addLine(to: CGPoint(x: 9, y: 1))
    path.addLine(to: CGPoint(x: 11.1, y: 3.7))
    path.addLine(to: CGPoint(x: 14, y: 1.9))
    path.addLine(to: CGPoint(x: 13.1, y: 6.3))
    path.addQuadCurve(to: CGPoint(x: 4.9, y: 6.3), control: CGPoint(x: 9, y: 5))
    path.closeSubpath()
  }

  var body: some View {
    GlyphCanvas { context in
      context.strokeGlobe(center: CGPoint(x: 9, y: 11.5), radius: 5.2)
      context.cut(Self.crown, lineWidth: 2.4)
      context.fill(Self.crown, with: .foreground)
      context.stroke(Self.crown, with: .foreground, style: StrokeStyle(lineWidth: 0.6, lineJoin: .round))
    }
  }
}
