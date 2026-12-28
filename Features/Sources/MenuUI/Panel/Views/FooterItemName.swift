//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The name of an icon and its keys. In a language where both are too wide, the name is more important.
struct FooterItemName: View {
  let item: FooterItem

  var body: some View {
    ViewThatFits(in: .horizontal) {
      HStack(spacing: 6) {
        Text(item.title)
        Text(verbatim: item.shortcut.symbols)
          .foregroundStyle(.tertiary)
      }

      Text(item.title)
    }
  }
}
