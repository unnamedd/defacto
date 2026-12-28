//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// How a card moves when it opens, changes its place and closes.
@MainActor
struct CardMotion {
  /// How far the card slides out from under the panel.
  let slide: CGFloat
  /// Whether the card moves to its new place when the panel closes or comes back.
  let changesPlace: Bool
  let openingDuration: TimeInterval
  let closingDuration: TimeInterval

  /// Starts fast and settles gently.
  let openingCurve = CAMediaTimingFunction(controlPoints: 0.16, 1, 0.3, 1)
  let closingCurve = CAMediaTimingFunction(name: .easeIn)
}
