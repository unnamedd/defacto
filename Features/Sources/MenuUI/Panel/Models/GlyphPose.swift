//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// How far one letter is from its normal place.
struct GlyphPose: Equatable {
  static let rest = GlyphPose()

  var offset = CGSize.zero
  var opacity: Double = 1

  /// How tall the letter is, around `pivot`.
  var height: CGFloat = 1

  /// What stays in place when the letter gets flatter, as a part of the font's ascent above the baseline.
  var pivot: CGFloat = GlyphPose.middleOfCapitals

  static let middleOfCapitals: CGFloat = 0.36
  static let middleOfSmallLetters: CGFloat = 0.27
}
