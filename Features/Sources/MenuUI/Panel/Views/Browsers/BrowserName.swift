//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A browser's name, with a crossed-out eye if the user hid the browser and it is there only as the default one.
struct BrowserName: View {
  let name: String
  let isHidden: Bool

  var body: some View {
    HStack(spacing: 4) {
      if isHidden {
        Image(symbol: .hideFilled)
          .font(.subheadline)
          .foregroundStyle(.secondary)
          .accessibilityHidden(true)
      }

      Text(name)
        .font(.callout)
        .lineLimit(1)
    }
  }
}
