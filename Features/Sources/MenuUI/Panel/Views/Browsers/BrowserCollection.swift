//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Shows the browsers in the chosen layout, and scrolls only when there are many.
///
/// The menu bar panel takes its height from its content, so the content must never depend on the height it is offered.
struct BrowserCollection: View {
  private static let scrollingHeight: CGFloat = 420

  let items: [BrowserItem]
  let layout: BrowserLayout

  var body: some View {
    if items.count > layout.visibleLimit {
      ScrollView {
        content
      }
      .edgeToEdgeScroll()
      .frame(height: Self.scrollingHeight)
    }
    else {
      content
        .fixedSize(horizontal: false, vertical: true)
    }
  }

  @ViewBuilder
  private var content: some View {
    switch layout {
    case .grid: BrowserGrid(items: items)
    case .list: BrowserList(items: items)
    }
  }
}
