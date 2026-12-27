//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct BrowserRow: View {
  let item: BrowserItem

  var body: some View {
    Button(action: item.select) {
      HStack(spacing: 10) {
        ApplicationIcon(image: item.icon, side: 28)
        Text(item.name)
          .lineLimit(1)
        Spacer()

        if item.isDefault {
          DefaultCheckmark()
        }
      }
      .padding(.horizontal, 8)
      .padding(.vertical, 5)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: item.isDefault))
  }
}
