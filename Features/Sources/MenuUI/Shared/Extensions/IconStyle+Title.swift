//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

extension IconStyle {
  var title: LocalizedStringKey {
    switch self {
    case .crown: "Crowned Globe"
    case .dial: "Selector Dial"
    case .pointer: "One Click"
    }
  }
}
