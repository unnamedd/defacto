//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

extension Double {
  /// Starts and ends slowly, for a progress from 0 to 1.
  var eased: Double {
    self * self * (3 - 2 * self)
  }

  /// How much of the part between `start` and `end` has passed, from 0 to 1.
  func part(from start: Double, to end: Double) -> Double {
    min(max((self - start) / (end - start), 0), 1)
  }
}
