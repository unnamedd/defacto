//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension Image {
  init(symbol: Symbol) {
    self.init(systemName: symbol.rawValue)
  }
}
