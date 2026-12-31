//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct BrowserGrid: View {
  private static let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 3)

  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let items: [BrowserItem]

  var body: some View {
    LazyVGrid(columns: Self.columns, spacing: 6) {
      ForEach(items) { item in
        BrowserTile(item: item)
          .transition(isMotionReduced ? .opacity : .pop)
      }
    }
    .animation(isMotionReduced ? nil : .resize, value: items.map(\.id))
  }
}
