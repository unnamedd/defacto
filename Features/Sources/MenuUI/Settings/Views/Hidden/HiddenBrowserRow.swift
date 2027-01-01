//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct HiddenBrowserRow: View {
  let item: HiddenBrowserItem

  var body: some View {
    HStack(spacing: 8) {
      ApplicationIcon(image: item.icon, side: 20, placeholder: .globe)

      Text(item.name)
        .lineLimit(1)
        .frame(maxWidth: .infinity, alignment: .leading)

      ActionButton(title: "Show", symbol: .show, action: item.show)
        .accessibilityLabel("Show \(item.name)")
    }
    .controlSize(.small)
  }
}
