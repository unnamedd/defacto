//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension Button where Label == SwiftUI.Label<Text, Image> {
  init(_ title: LocalizedStringKey, symbol: Symbol, action: @escaping () -> Void) {
    self.init(title, systemImage: symbol.rawValue, action: action)
  }
}
