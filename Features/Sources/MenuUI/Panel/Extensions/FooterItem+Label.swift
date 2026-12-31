//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

extension FooterItem {
  var title: LocalizedStringKey {
    switch self {
    case .quit: "Quit Defacto"
    case .settings: "Settings"
    case .tips: "Tips"
    case .update: "Check for Updates"
    }
  }

  var symbol: Symbol {
    switch self {
    case .quit: .power
    case .settings: .gear
    case .tips: .lightbulb
    case .update: .download
    }
  }
}
