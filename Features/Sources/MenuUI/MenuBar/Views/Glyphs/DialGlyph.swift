//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - DialGlyph

struct DialGlyph: View {
  private static let center = CGPoint(x: 8.8, y: 11.3)
  private static let selectedAngle = 40.0

  let letter: String?

  var body: some View {
    GlyphCanvas(letter: letter) { context in
      for angle in angles {
        let radius = angle == Self.selectedAngle ? 1.65 : 1
        context.fill(Self.circle(at: Self.point(angle: angle, distance: 7.8), radius: radius), with: .foreground)
      }

      context.fill(Self.circle(at: Self.center, radius: 5.4), with: .foreground)
      context.cut(Self.notch, lineWidth: 1.5)
    }
  }

  /// The letter takes the place of the last dot.
  private var angles: [Double] {
    [-80, -40, 0, 40] + (letter == nil ? [80] : [])
  }

  private static var notch: Path {
    Path { path in
      path.move(to: point(angle: selectedAngle, distance: 1.8))
      path.addLine(to: point(angle: selectedAngle, distance: 3.8))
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
