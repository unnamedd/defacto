//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import DesignSystem
import MenuBar
import ReleaseNotes
import SwiftUI
import Tips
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
      GuideCard(
        title: Tip.focus.title,
        steps: Tip.focus.steps,
        button: ActionButton(
          title: "Open Focus Settings",
          symbol: .openElsewhere,
          tint: .accentColor,
          action: viewModel.tips.showFocusSettings,
        ),
        close: viewModel.cards.close,
      )

    case .hideIcon:
      HideIconCard(
        message: "Defacto keeps running, so a Focus can still change your browser. When you need the panel, **open Defacto again**, for example with Spotlight.",
        close: viewModel.cards.close,
        hideIcon: viewModel.hideIcon,
      )

    case .permission:
      PermissionCard(confirmation: viewModel.models.confirmation, cards: viewModel.cards)

    case .quit:
      QuitCard(viewModel: viewModel)

    case .settings:
      SettingsCard(viewModel: viewModel)

    case .tips:
      TipsCard(
        tips: Tip.allCases,
        status: viewModel.tips.status,
        close: viewModel.cards.close,
        follow: viewModel.tips.follow,
      )

    case .update:
      UpdateCard(
        app: viewModel.info.updatedApp,
        update: viewModel.models.update,
        checkForUpdates: viewModel.checkForUpdates,
      )
    }
  }
}
