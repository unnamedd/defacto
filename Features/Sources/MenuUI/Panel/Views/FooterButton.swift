//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
import SwiftUI

// MARK: - FooterButton

/// An icon that gets its color under the pointer and reports itself, so that the footer can show its name.
struct FooterButton: View {
  @Environment(\.colorScheme) private var colorScheme

  let item: FooterItem
  var isSelected = false
  var hasNews = false
  @Binding var hoveredItem: FooterItem?
  let action: () -> Void

  var body: some View {
    IconButton(
      title: item.title,
      symbol: item.symbol,
      isSelected: isSelected,
      tint: color,
      side: 28,
      action: press,
    )
    .foregroundStyle(isActive ? AnyShapeStyle(color) : AnyShapeStyle(.secondary))
    .animation(.easeOut(duration: 0.15), value: isActive)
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
  var color: Color {
    item.color(in: colorScheme)
  }

  var isActive: Bool {
    isSelected || hoveredItem == item
  }

  /// Holding the keys of a shortcut down would open and close the card again and again.
  func press() {
    if NSApplication.shared.currentEvent?.isRepeatedKey != true {
      action()
    }
  }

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
