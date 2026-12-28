//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension Tip {
  var color: Color {
    switch self {
    case .confirmation: .blue
    case .focus: .indigo
    case .icon: .purple
    case .letter: .orange
    case .login: .green
    case .menu: .pink
    }
  }
}
