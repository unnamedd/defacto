//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

/// How rarely the app's name moves, and how fast it turns.
struct NameRhythm {
  static let calm = NameRhythm(openings: 5, pause: 30 * 60, delay: 1, turn: 0.45, stay: 1.5)

  /// Both the openings and the pause have to pass before the name moves by itself.
  let openings: Int
  let pause: TimeInterval

  /// The panel is only open for a few seconds, but the name should not move while it appears.
  let delay: TimeInterval

  /// How long the sign takes to turn, and how long it shows a browser.
  let turn: TimeInterval
  let stay: TimeInterval
}
