//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

extension IconStyle {
  /// The drawing around the letter in the menu bar.
  @ViewBuilder
  var glyph: some View {
    switch self {
    case .crown: CrownGlyph()
    case .dial: DialGlyph()
    case .pointer: PointerGlyph()
    }
  }
}
