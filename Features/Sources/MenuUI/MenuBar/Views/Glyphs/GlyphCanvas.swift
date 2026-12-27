//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - GlyphCanvas

/// Draws a one-colour symbol on an 18 by 18 grid, the size of a menu bar icon.
struct GlyphCanvas: View {
  static let side: CGFloat = 18

  let draw: (inout GraphicsContext) -> Void

  var body: some View {
    Canvas { context, size in
      context.scaleBy(x: size.width / Self.side, y: size.height / Self.side)
      context.drawLayer { draw(&$0) }
    }
    .aspectRatio(1, contentMode: .fit)
  }
}

extension GraphicsContext {
  /// Removes `path` from what is already drawn.
  mutating func cut(_ path: Path, lineWidth: CGFloat) {
    let style = StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round)
    blendMode = .destinationOut
    fill(path, with: .foreground)
    stroke(path, with: .foreground, style: style)
    blendMode = .normal
  }

  func strokeGlobe(center: CGPoint, radius: CGFloat) {
    let bounds = CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
    var path = Path(ellipseIn: bounds)
    path.addEllipse(in: bounds.insetBy(dx: radius * 0.55, dy: 0))
    path.move(to: CGPoint(x: bounds.minX, y: center.y))
    path.addLine(to: CGPoint(x: bounds.maxX, y: center.y))
    stroke(path, with: .foreground, lineWidth: 1.25)
  }
}
