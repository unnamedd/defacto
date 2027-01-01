//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import MenuBar
import SwiftUI

// MARK: - Poses

extension NameAnimation {
  /// Where each letter is when `progress` of the animation has passed, from 0 to 1.
  func poses(widths: [CGFloat], progress: Double) -> [GlyphPose] {
    widths.indices.map { pose(of: $0, widths: widths, progress: progress) }
  }

  /// How far the whole word is turned, in radians. Half a turn shows it from behind, mirrored.
  func angle(progress: Double) -> Double {
    guard self == .flip
    else {
      return 0
    }

    return .pi * (progress.part(from: 0, to: 0.18).eased - progress.part(from: 0.82, to: 1).eased)
  }
}

// MARK: - Private Methods

private extension NameAnimation {
  /// The "c" and the "t" of Defacto, which the typo swaps, and the "o", which winks.
  static let swapped = (first: 4, second: 5)
  static let eye = 6

  func pose(of index: Int, widths: [CGFloat], progress: Double) -> GlyphPose {
    switch self {
    case .breathe:
      GlyphPose(opacity: 1 - 0.6 * bump(progress))

    case .nudge:
      GlyphPose(offset: CGSize(width: 1.5 * sin(4 * .pi * progress) * (1 - progress), height: 0))

    case .flip,
         .shine:
      .rest

    case .typo:
      typo(of: index, widths: widths, progress: progress)

    case .wave:
      wave(of: index, count: widths.count, progress: progress)

    case .wink:
      index == Self.eye
        ? GlyphPose(height: 1 - 0.82 * min(1, 1.4 * bump(progress)), pivot: GlyphPose.middleOfSmallLetters)
        : .rest
    }
  }

  /// Two letters swap places, stay wrong just long enough to be noticed, and swap back.
  func typo(of index: Int, widths: [CGFloat], progress: Double) -> GlyphPose {
    guard widths.count > Self.swapped.second
    else {
      return .rest
    }

    let amount = progress.part(from: 0, to: 0.16).eased - progress.part(from: 0.72, to: 0.88).eased
    let hop = 1.5 * sin(.pi * amount)

    return switch index {
    case Self.swapped.first: GlyphPose(offset: CGSize(width: widths[Self.swapped.second] * amount, height: -hop))
    case Self.swapped.second: GlyphPose(offset: CGSize(width: -widths[Self.swapped.first] * amount, height: hop))
    default: .rest
    }
  }

  /// Every letter hops once, a little after the one before it.
  func wave(of index: Int, count: Int, progress: Double) -> GlyphPose {
    let start = 0.6 * Double(index) / Double(max(count - 1, 1))
    return GlyphPose(offset: CGSize(width: 0, height: -2 * bump(progress.part(from: start, to: start + 0.4))))
  }

  /// Rises softly from 0 to 1 and falls back.
  func bump(_ progress: Double) -> Double {
    pow(sin(.pi * progress), 2)
  }
}
