//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension View {
  /// Lets a scroll view reach the edges of the panel or card, so that its scroll bar is there too.
  /// The content keeps the usual padding.
  func edgeToEdgeScroll(_ edges: Edge.Set = .horizontal) -> some View {
    contentMargins(edges, BrowserPanel.padding, for: .scrollContent)
      .padding(edges, -BrowserPanel.padding)
  }
}
