//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// How one side of the sign looks while the sign turns.
struct NameSide: Equatable {
  let angle: Double
  let opacity: Double

  /// - Parameter turns: How far the sign has turned, with 1 for half a turn.
  init(isBack: Bool, turns: Double, isMotionReduced: Bool) {
    let distance = (turns - (isBack ? 1 : 0)).remainder(dividingBy: 2)

    if isMotionReduced {
      angle = 0
      opacity = max(0, 1 - 2 * abs(distance))
    }
    else {
      angle = .pi * distance
      opacity = abs(distance) < 0.5 ? 1 : 0
    }
  }
}
