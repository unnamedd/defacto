//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

extension IconStyle {
  /// The app icon for this style. It comes with the app, because macOS can return a placeholder after an update.
  var artwork: Image {
    switch self {
    case .crown: Image("CrownIcon", bundle: .module)
    case .dial: Image("DialIcon", bundle: .module)
    case .pointer: Image("PointerIcon", bundle: .module)
    }
  }
}
