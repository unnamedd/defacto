//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import SwiftUI

// MARK: - Light

extension NameAnimation {
  func draw(over glyphs: [Text.Layout.RunSlice], progress: Double, in context: inout GraphicsContext) {
    if self == .shine {
      context.drawLight(at: progress, over: glyphs)
    }
  }
}

// MARK: - GraphicsContext Extension

private extension GraphicsContext {
  /// The letters are half transparent, so drawing them again inside the light makes them brighter.
  func drawLight(at progress: Double, over glyphs: [Text.Layout.RunSlice]) {
    let bounds = glyphs.bounds
    let width: CGFloat = 26
    let start = bounds.minX - width + (bounds.width + width) * progress
    let band = CGRect(x: start, y: bounds.minY, width: width, height: bounds.height)

    drawLayer { layer in
      layer.clipToLayer { mask in
        mask.fill(Path(band), with: .linearGradient(
          Gradient(colors: [.clear, .black, .clear]),
          startPoint: CGPoint(x: band.minX, y: band.midY),
          endPoint: CGPoint(x: band.maxX, y: band.midY),
        ))
      }

      for glyph in glyphs + glyphs {
        layer.draw(glyph)
      }
    }
  }
}
