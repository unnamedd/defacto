//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

extension CardMotion {
  static let full = CardMotion(slide: 28, changesPlace: true, openingDuration: 0.38, closingDuration: 0.16)

  /// Only fades, for people who turned on Reduce Motion.
  static let reduced = CardMotion(slide: 0, changesPlace: false, openingDuration: 0.2, closingDuration: 0.16)

  static var preferred: CardMotion {
    NSWorkspace.shared.accessibilityDisplayShouldReduceMotion ? .reduced : .full
  }
}
