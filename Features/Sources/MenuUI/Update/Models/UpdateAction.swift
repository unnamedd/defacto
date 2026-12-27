//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The one thing the user can do about an update step, besides closing the card.
enum UpdateAction {
  case cancel
  case install
  case retry
}
