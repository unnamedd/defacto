//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// What the user can do about a tip.
enum TipStatus: Equatable {
  case action(LocalizedStringKey, Symbol)
  case done
  case nothingToDo
}
