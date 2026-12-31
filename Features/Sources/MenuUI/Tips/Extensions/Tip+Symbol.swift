//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem

extension Tip {
  var symbol: Symbol {
    switch self {
    case .confirmation: .tap
    case .focus: .moon
    case .icon: .brush
    case .letter: .letter
    case .login: .power
    case .menu: .click
    }
  }
}
