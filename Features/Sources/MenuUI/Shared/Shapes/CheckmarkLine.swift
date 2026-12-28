//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - CheckmarkLine

/// A checkmark as one line, from its short end to its long one, so that it can be drawn like with a pen.
///
/// It has the proportions of the check in the symbol `checkmark.circle.fill`.
struct CheckmarkLine: Shape {
  func path(in rect: CGRect) -> Path {
    Path { path in
      path.move(to: rect.point(at: UnitPoint(x: 0.309, y: 0.533)))
      path.addLine(to: rect.point(at: UnitPoint(x: 0.444, y: 0.7)))
      path.addLine(to: rect.point(at: UnitPoint(x: 0.69, y: 0.321)))
    }
  }
}

// MARK: - CGRect Extension

private extension CGRect {
  func point(at unit: UnitPoint) -> CGPoint {
    CGPoint(x: minX + width * unit.x, y: minY + height * unit.y)
  }
}
