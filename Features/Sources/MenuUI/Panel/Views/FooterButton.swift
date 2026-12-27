//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - FooterButton

/// An icon that lights up under the pointer and reports itself, so that the footer can show its name.
struct FooterButton: View {
  let item: FooterItem
  var isSelected = false
  var hasNews = false
  @Binding var hoveredItem: FooterItem?
  let action: () -> Void

  var body: some View {
    IconButton(title: item.title, symbol: item.symbol, isSelected: isSelected, side: 28, action: action)
      .foregroundStyle(.secondary)
      .overlay(alignment: .topTrailing) {
        if hasNews {
          NewsDot()
            .allowsHitTesting(false)
        }
      }
      .onHover(perform: report)
  }
}

// MARK: - Private Methods

private extension FooterButton {
  /// The next icon can report before this one is left, so this only clears itself.
  func report(isHovered: Bool) {
    if isHovered {
      hoveredItem = item
    }
    else if hoveredItem == item {
      hoveredItem = nil
    }
  }
}
