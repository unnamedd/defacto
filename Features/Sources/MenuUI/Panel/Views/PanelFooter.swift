//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - PanelFooter

struct PanelFooter: View {
  @AppStorage("hasSeenTips") private var hasSeenTips = false
  @State private var hoveredItem: FooterItem?

  let viewModel: BrowserPanel.ViewModel

  var body: some View {
    HStack(spacing: 4) {
      FooterButton(item: .settings, isSelected: viewModel.card == .settings, hoveredItem: $hoveredItem) {
        viewModel.toggle(.settings)
      }
      .keyboardShortcut(FooterItem.settings.shortcut)

      FooterButton(
        item: .tips,
        isSelected: viewModel.card == .tips,
        hasNews: hasSeenTips == false,
        hoveredItem: $hoveredItem,
        action: toggleTips,
      )
      .keyboardShortcut(FooterItem.tips.shortcut)

      FooterButton(
        item: .update,
        isSelected: viewModel.card == .update,
        hoveredItem: $hoveredItem,
        action: viewModel.toggleUpdate,
      )
      .keyboardShortcut(FooterItem.update.shortcut)

      FooterHint(appName: viewModel.info.name, nameAnimator: viewModel.nameAnimator, item: hoveredItem)
        .frame(maxWidth: .infinity)

      // Its shortcut is in `QuitCommands`, because macOS would quit without asking.
      FooterButton(
        item: .quit,
        isSelected: viewModel.card == .quit,
        hoveredItem: $hoveredItem,
        action: viewModel.requestQuit,
      )
      .background {
        QuitReturnKey(isAsking: viewModel.card == .quit, quitApp: viewModel.quit)
      }
    }
    .padding(.horizontal, -6)
    .padding(.vertical, -4)
  }
}

// MARK: - Private Methods

private extension PanelFooter {
  func toggleTips() {
    hasSeenTips = true
    viewModel.toggle(.tips)
  }
}
