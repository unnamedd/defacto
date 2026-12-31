//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// Brings hidden browsers back. Takes no space when there are none.
struct HiddenBrowserList: View {
  let items: [HiddenBrowserItem]

  var body: some View {
    if items.isEmpty == false {
      Divider()
        .transition(.dissolve)

      VStack(alignment: .leading, spacing: 8) {
        Text("Hidden Browsers")
          .font(.callout)
          .foregroundStyle(.secondary)
          .accessibilityAddTraits(.isHeader)

        ForEach(items) { item in
          HiddenBrowserRow(item: item)
            .transition(.dissolve)
        }
      }
      .transition(.dissolve)
    }
  }
}
