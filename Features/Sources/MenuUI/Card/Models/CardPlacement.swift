//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Where a card is, for the views in it.
@MainActor
@Observable
final class CardPlacement {
  /// Whether the card took the place of the closed panel.
  var isAlone = false
}
