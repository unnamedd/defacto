//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import ReleaseNotes
import SwiftUI
import UpdateFlow

// MARK: - CardContent

/// Shows the right card, or nothing.
struct CardContent: View {
  let card: PanelCard?
  let viewModel: BrowserPanel.ViewModel

  var body: some View {
    CardNavigation(card: card, path: viewModel.cards, content: view)
  }
}

// MARK: - Private Views

private extension CardContent {
  @ViewBuilder
  func view(for card: PanelCard) -> some View {
    switch card {
    case .changelog:
      ChangelogCard(changelog: viewModel.info.changelog, close: viewModel.cards.close)

    case .focusGuide:
      FocusGuideCard(viewModel: viewModel.tips)

    case .hideIcon:
      HideIconCard(cards: viewModel.cards, hideIcon: viewModel.hideIcon)

    case .permission:
      PermissionCard(confirmation: viewModel.models.confirmation, cards: viewModel.cards)

    case .quit:
      QuitCard(
        cards: viewModel.cards,
        confirmation: viewModel.models.quitConfirmation,
        changesBackAfterFocus: viewModel.models.focusSwitcher.changesBack,
        quitApp: viewModel.quit,
      )

    case .settings:
      SettingsCard(viewModel: viewModel)

    case .tips:
      TipsCard(viewModel: viewModel.tips)

    case .update:
      UpdateCard(
        app: viewModel.info.updatedApp,
        update: viewModel.models.update,
        checkForUpdates: viewModel.checkForUpdates,
      )
    }
  }
}
