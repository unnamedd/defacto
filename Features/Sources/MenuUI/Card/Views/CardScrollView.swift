//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The scrolling content of a long card. It reaches the card's edges, and the content keeps the usual padding.
struct CardScrollView<Content: View>: View {
  let height: CGFloat
  @ViewBuilder let content: Content

  var body: some View {
    ScrollView {
      LazyVStack(alignment: .leading, spacing: 18) {
        content
      }
    }
    .edgeToEdgeScroll([.horizontal, .bottom])
    .frame(height: height)
  }
}
