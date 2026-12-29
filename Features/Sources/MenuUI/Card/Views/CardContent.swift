//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Shows the right card, or nothing. One card dissolves into the next.
struct CardContent: View {
  let card: PanelCard?
  let viewModel: BrowserPanel.ViewModel

  @Environment(\.accessibilityReduceMotion) private var reducesMotion

  var body: some View {
    ZStack(alignment: .top) {
      currentCard
        .transition(reducesMotion ? .opacity : .dissolve)
    }
    .animation(.smooth, value: card)
  }

  @ViewBuilder private var currentCard: some View {
    switch card {
    case .changelog:
      ChangelogCard(changelog: viewModel.info.changelog, cards: viewModel.cards)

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
        version: viewModel.info.version,
        update: viewModel.models.update,
        checkForUpdates: viewModel.checkForUpdates,
      )

    case nil:
      EmptyView()
    }
  }
}
