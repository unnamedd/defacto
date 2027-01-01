//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

// MARK: - BrowserTile

struct BrowserTile: View {
  @Environment(\.isOptionPressed) private var isOptionPressed
  @State private var isHovered = false

  let item: BrowserItem

  var body: some View {
    Button(action: click) {
      VStack(spacing: 6) {
        ApplicationIcon(image: item.icon, side: 52, placeholder: .globe)
          .overlay(alignment: .bottomTrailing) {
            DefaultCheckmark(isShown: item.isDefault)
          }
          .overlay(alignment: .topTrailing) {
            FocusMoon(isShown: item.isChosenByFocus)
          }

        BrowserName(name: item.name, isHidden: showsEye)
      }
      .padding(.horizontal, 4)
      .padding(.vertical, 10)
      .frame(maxWidth: .infinity)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: item.isDefault))
    .onHover { isHovered = $0 }
    .help(help)
    .contextMenu {
      BrowserMenu(item: item)
    }
  }
}

// MARK: - Private Methods

private extension BrowserTile {
  /// With Option, the browser under the pointer already looks the way it will after a click.
  var showsEye: Bool {
    isOptionPressed && isHovered && item.canChangeVisibility ? item.isHidden == false : item.isHidden
  }

  func click() {
    if isOptionPressed {
      item.changeVisibility()
    }
    else {
      item.select()
    }
  }

  var help: Text {
    if item.isHidden {
      return Text("\(item.name) is hidden from the list. You see it because it’s your default browser.")
    }

    return item.isChosenByFocus ? Text("Your Focus chose \(item.name).") : Text(verbatim: item.name)
  }
}
