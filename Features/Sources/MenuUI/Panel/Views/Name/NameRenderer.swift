//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - NameRenderer

/// Draws a name letter by letter. macOS still places the letters, so a name at rest looks like any other text.
struct NameRenderer: TextRenderer {
  let animation: NameAnimation?
  let progress: Double
  let isBack: Bool
  let isMotionReduced: Bool

  /// How far the sign has turned. SwiftUI animates it from the current turn to the next one.
  var turns: Double

  var animatableData: Double {
    get { turns }
    set { turns = newValue }
  }

  var displayPadding: EdgeInsets {
    EdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4)
  }

  func draw(layout: Text.Layout, in context: inout GraphicsContext) {
    let side = NameSide(isBack: isBack, turns: turns, isMotionReduced: isMotionReduced)

    guard side.opacity > 0
    else {
      return
    }

    let glyphs = layout.flatMap(\.self).flatMap(\.self)
    context.opacity *= side.opacity
    context.turn(by: side.angle + (animation?.angle(progress: progress) ?? 0), around: glyphs.bounds)

    for (glyph, pose) in zip(glyphs, poses(of: glyphs)) {
      context.draw(glyph, in: pose)
    }

    if animation == .shine {
      context.drawLight(at: progress, over: glyphs)
    }
  }
}

// MARK: - Private Methods

private extension NameRenderer {
  func poses(of glyphs: [Text.Layout.RunSlice]) -> [GlyphPose] {
    animation?.poses(widths: glyphs.map(\.typographicBounds.width), progress: progress)
      ?? glyphs.map { _ in .rest }
  }
}

// MARK: - GraphicsContext Extension

private extension GraphicsContext {
  /// Turns everything drawn from now on like a sign, with the near side a little bigger than the far one.
  mutating func turn(by angle: Double, around bounds: CGRect) {
    guard angle != 0
    else {
      return
    }

    var perspective = CATransform3DIdentity
    perspective.m34 = -1 / 160

    let turn = CATransform3DConcat(
      CATransform3DConcat(
        CATransform3DMakeTranslation(-bounds.midX, -bounds.midY, 0),
        CATransform3DConcat(CATransform3DMakeRotation(angle, 0, 1, 0), perspective),
      ),
      CATransform3DMakeTranslation(bounds.midX, bounds.midY, 0),
    )

    addFilter(.projectionTransform(ProjectionTransform(turn)))
  }

  func draw(_ glyph: Text.Layout.RunSlice, in pose: GlyphPose) {
    let bounds = glyph.typographicBounds
    let pivot = bounds.origin.y - bounds.ascent * pose.pivot

    var copy = self
    copy.opacity *= pose.opacity
    copy.translateBy(x: pose.offset.width, y: pose.offset.height + pivot)
    copy.scaleBy(x: 1, y: pose.height)
    copy.translateBy(x: 0, y: -pivot)
    copy.draw(glyph)
  }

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

// MARK: - Array Extension

private extension [Text.Layout.RunSlice] {
  var bounds: CGRect {
    map(\.typographicBounds.rect).reduce(.null) { $0.union($1) }
  }
}
