//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

struct DownloadProgress {
  var expected: UInt64 = 0
  var received: UInt64 = 0

  /// `nil` until the size is known.
  var fraction: Double? {
    expected > 0 ? min(1, Double(received) / Double(expected)) : nil
  }
}
