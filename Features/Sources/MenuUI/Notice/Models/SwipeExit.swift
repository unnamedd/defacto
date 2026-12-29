//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import QuartzCore

/// The rest of the way out, after a hand has pushed a notice far enough.
///
/// It goes on at the speed of the hand. A slow one gets faster on the way, so that the notice doesn’t crawl away.
struct SwipeExit {

  // MARK: - Private Properties

  private static let shortest: TimeInterval = 0.05
  private static let longest: TimeInterval = 0.6

  // MARK: - Properties

  let duration: TimeInterval

  /// How fast the notice starts, compared to the average on its way: 1 is the same speed all along.
  let start: CGFloat

  // MARK: - Computed Properties

  var curve: CAMediaTimingFunction {
    CAMediaTimingFunction(controlPoints: 0.4, Float(0.4 * start), 0.7, 0.7)
  }

  // MARK: - Initializer

  init(distance: CGFloat, speed: CGFloat) {
    let speed = max(speed, 1)
    duration = min(max(distance / speed, Self.shortest), Self.longest)
    start = distance > 0 ? min(speed * duration / distance, 1) : 1
  }
}
