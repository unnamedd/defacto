//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem

/// The words and symbol for each update step.
struct UpdateMessage {
  let symbol: Symbol
  let title: String
  let detail: String
  var isInProgress = false
  var progress: Double?
}
