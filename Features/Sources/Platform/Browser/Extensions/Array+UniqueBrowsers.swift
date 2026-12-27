//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

extension [Browser] {
  /// Keeps the first copy of each browser. The system lists its preferred copy first.
  func uniqueByIdentifier() -> [Browser] {
    var seen: Set<String> = []
    return filter { seen.insert($0.id).inserted }
  }
}
