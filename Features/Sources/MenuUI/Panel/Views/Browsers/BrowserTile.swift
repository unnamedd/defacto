//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - BrowserTile

struct BrowserTile: View {
  let item: BrowserItem

  var body: some View {
    Button(action: item.select) {
      VStack(spacing: 6) {
        ApplicationIcon(image: item.icon, side: 52)
          .overlay(alignment: .bottomTrailing) {
            DefaultCheckmark(isShown: item.isDefault)
          }

        BrowserName(name: item.name, isHidden: item.isHidden)
      }
      .padding(.horizontal, 4)
      .padding(.vertical, 10)
      .frame(maxWidth: .infinity)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: item.isDefault))
    .help(help)
    .contextMenu {
      BrowserMenu(item: item)
    }
  }
}

// MARK: - Private Methods

private extension BrowserTile {
  var help: Text {
    item.isHidden
      ? Text("\(item.name) is hidden from the list. You see it because it’s your default browser.")
      : Text(verbatim: item.name)
  }
}
