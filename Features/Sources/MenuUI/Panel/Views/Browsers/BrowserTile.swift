//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct BrowserTile: View {
  let item: BrowserItem

  var body: some View {
    Button(action: item.select) {
      VStack(spacing: 6) {
        ApplicationIcon(image: item.icon, side: 52)
          .overlay(alignment: .bottomTrailing) {
            if item.isDefault {
              DefaultCheckmark()
                .font(.title3)
            }
          }

        Text(item.name)
          .font(.callout)
          .lineLimit(1)
      }
      .padding(.horizontal, 4)
      .padding(.vertical, 10)
      .frame(maxWidth: .infinity)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: item.isDefault))
    .help(item.name)
    .contextMenu {
      BrowserMenu(item: item)
    }
  }
}
