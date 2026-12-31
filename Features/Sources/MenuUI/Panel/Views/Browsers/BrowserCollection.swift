//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import MenuBar
import SwiftUI

/// Shows the browsers, and scrolls only when there are many.
///
/// The menu bar panel takes its height from its content, so the content must never depend on the height it is offered.
struct BrowserCollection: View {
  /// How many browsers fit before the panel scrolls.
  private static let visibleLimit = 12
  private static let scrollingHeight: CGFloat = 420

  let items: [BrowserItem]

  var body: some View {
    if items.count > Self.visibleLimit {
      ScrollView {
        BrowserGrid(items: items)
      }
      .edgeToEdgeScroll([.horizontal, .top])
      .frame(height: Self.scrollingHeight)
    }
    else {
      BrowserGrid(items: items)
        .smoothHeight()
        .clipped()
    }
  }
}
