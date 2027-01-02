//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Tips

/// Something Defacto can do that is easy to miss. The most useful one comes first.
enum Tip: TipItem, CaseIterable {
  case focus
  case confirmation
  case login
  case letter
  case menu
  case icon
}
