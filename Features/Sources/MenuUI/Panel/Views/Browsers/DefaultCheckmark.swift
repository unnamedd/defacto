//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct DefaultCheckmark: View {
  var body: some View {
    Image(symbol: .check)
      .symbolRenderingMode(.palette)
      .foregroundStyle(.white, Color.accentColor)
      .accessibilityHidden(true)
  }
}
