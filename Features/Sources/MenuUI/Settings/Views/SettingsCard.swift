//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import DesignSystem
import MenuBar
import SwiftUI

struct SettingsCard: View {
  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let viewModel: BrowserPanel.ViewModel

  var body: some View {
    let models = viewModel.models
    let cards = viewModel.cards

    Card(title: "Settings", cards: cards) {
      IconPicker(appIcon: models.appIcon)
      Divider()
      LaunchAtLoginToggle(launchAtLogin: models.launchAtLogin)
      MenuBarToggle(presence: models.menuBarPresence) { cards.push(.hideIcon) }
      QuitConfirmationToggle(confirmation: models.quitConfirmation)
      ConfirmationRow(confirmation: models.confirmation) { cards.push(.permission) }
      HiddenBrowserList(items: viewModel.hiddenItems)
      Divider()
      AboutSection(info: viewModel.info, style: models.appIcon.style) { cards.push(.changelog) }
    }
    .animation(isMotionReduced ? nil : .resize, value: viewModel.hiddenItems.map(\.id))
  }
}
