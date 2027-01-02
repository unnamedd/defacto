//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import DesignSystem
import MenuBar
import SwiftUI

// MARK: - SettingsCard

struct SettingsCard: View {
  /// How many hidden browsers fit before the card scrolls, so that it is never too high for a small screen.
  private static let visibleHiddenBrowsers = 3

  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let viewModel: BrowserPanel.ViewModel

  var body: some View {
    let hiddenItems = viewModel.hiddenItems

    Card(title: "Settings", cards: viewModel.cards) {
      if hiddenItems.count > Self.visibleHiddenBrowsers {
        CardScrollView(height: 570) { groups(hiddenItems: hiddenItems) }
      }
      else {
        groups(hiddenItems: hiddenItems)
      }
    }
    .animation(isMotionReduced ? nil : .resize, value: hiddenItems.map(\.id))
  }
}

// MARK: - Private Views

private extension SettingsCard {
  func groups(hiddenItems: [HiddenBrowserItem]) -> some View {
    let models = viewModel.models
    let cards = viewModel.cards

    return VStack(alignment: .leading, spacing: 14) {
      SettingsGroup(title: "General") {
        LaunchAtLoginToggle(launchAtLogin: models.launchAtLogin)
        MenuBarToggle(presence: models.menuBarPresence) { cards.push(.hideIcon) }
        QuitConfirmationToggle(confirmation: models.quitConfirmation)
        ConfirmationRow(confirmation: models.confirmation) { cards.push(.permission) }
      }

      HiddenBrowserList(items: hiddenItems)

      SettingsGroup(title: "Appearance") {
        IconPicker(appIcon: models.appIcon)
      }

      SettingsGroup {
        AboutSection(info: viewModel.info, style: models.appIcon.style) { cards.push(.changelog) }
      }
    }
  }
}
