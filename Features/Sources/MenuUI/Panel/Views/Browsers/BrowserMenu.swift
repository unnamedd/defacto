//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// What else a browser can do, for a right-click.
struct BrowserMenu: View {
  let item: BrowserItem

  var body: some View {
    Group {
      Button("Open", symbol: .openElsewhere, action: item.open)
      Button("Set as Default", symbol: .checkOutline, action: item.select)
        .disabled(item.isDefault)

      Divider()

      Button("Show in Finder", symbol: .folder, action: item.showInFinder)

      if item.isHidden {
        Button("Show in the List", symbol: .show, action: item.show)
      }
      else {
        Button("Hide from the List", symbol: .hide, action: item.hide)
          .disabled(item.isDefault)
      }
    }
    .labelStyle(.titleAndIcon)
  }
}
