//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - GraphicsContext Extension

extension GraphicsContext {
  /// Draws a letter in the bottom right corner, with a gap around it that keeps it apart from the drawing below.
  mutating func drawLetter(_ letter: String, in size: CGSize) {
    let text = resolve(Text(letter).font(.system(size: 10, weight: .heavy, design: .rounded)))
    let textSize = text.measure(in: size)

    // Narrow letters move away from the edge, towards the drawing. Whole points keep the letter sharp.
    let slot = max(textSize.width, 7)
    let origin = CGPoint(
      x: (size.width - (slot + textSize.width) / 2).rounded(),
      y: size.height - 1 - text.firstBaseline(in: textSize),
    )

    blendMode = .destinationOut
    for offset in Self.gapOffsets {
      draw(text, at: CGPoint(x: origin.x + offset.width, y: origin.y + offset.height), anchor: .topLeading)
    }

    blendMode = .normal
    draw(text, at: origin, anchor: .topLeading)
  }
}

// MARK: - Private Methods

private extension GraphicsContext {
  /// Text has no outline to cut out, so the letter is cut out all around its place instead.
  static var gapOffsets: [CGSize] {
    let width = 1.4

    return stride(from: 0.0, to: 2 * .pi, by: .pi / 8).map { angle in
      CGSize(width: width * cos(angle), height: width * sin(angle))
    }
  }
}
