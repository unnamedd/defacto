//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar

/// The small ways the app's name in the footer comes alive. Every one ends where it began.
enum NameAnimation: LetterAnimation, CaseIterable {
  case breathe
  case flip
  case nudge
  case shine
  case typo
  case wave
  case wink

  var duration: Double {
    switch self {
    case .breathe: 1.8
    case .flip: 2.4
    case .nudge: 0.5
    case .shine: 1.1
    case .typo: 1.6
    case .wave: 0.9
    case .wink: 0.45
    }
  }
}
