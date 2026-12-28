//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

/// The chosen symbol, with the first letter of the default browser over its bottom right corner.
struct MenuBarIcon: View {
  let style: IconStyle
  let letter: String?

  var body: some View {
    switch style {
    case .crown: CrownGlyph(letter: letter)
    case .dial: DialGlyph(letter: letter)
    case .pointer: PointerGlyph(letter: letter)
    }
  }
}
