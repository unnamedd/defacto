//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - DialGlyph

struct DialGlyph: View {
  private static let center = CGPoint(x: 9, y: 11)
  private static let selectedAngle = 40.0

  var body: some View {
    GlyphCanvas { context in
      for angle in stride(from: -80.0, through: 80, by: 40) {
        let radius = angle == Self.selectedAngle ? 1.45 : 0.85
        context.fill(Self.circle(at: Self.point(angle: angle, distance: 7.3), radius: radius), with: .foreground)
      }

      context.fill(Self.circle(at: Self.center, radius: 4.9), with: .foreground)
      context.cut(Self.notch, lineWidth: 1.5)
    }
  }

  private static var notch: Path {
    Path { path in
      path.move(to: point(angle: selectedAngle, distance: 1.6))
      path.addLine(to: point(angle: selectedAngle, distance: 3.4))
    }
  }
}

// MARK: - Private Methods

private extension DialGlyph {
  static func point(angle: Double, distance: Double) -> CGPoint {
    let radians = angle * .pi / 180
    return CGPoint(x: center.x + distance * sin(radians), y: center.y - distance * cos(radians))
  }

  static func circle(at center: CGPoint, radius: Double) -> Path {
    Path(ellipseIn: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
  }
}
