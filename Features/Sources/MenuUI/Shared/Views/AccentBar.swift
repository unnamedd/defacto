//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The colored part of a progress bar. `start` and `length` are fractions of the whole bar.
struct AccentBar: View {
  let start: Double
  let length: Double

  var body: some View {
    GeometryReader { bar in
      Capsule()
        .fill(Color.accentColor)
        .frame(width: bar.size.width * length)
        .offset(x: bar.size.width * start)
    }
  }
}
