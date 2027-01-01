//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings

extension QuitCard {
  /// macOS doesn’t start the app when a Focus ends, so the card says so while there is a browser to go back to.
  init(viewModel: BrowserPanel.ViewModel) {
    self.init(
      appName: viewModel.info.name,
      message: viewModel.models.focusSwitcher.changesBack
        ? "When your Focus ends, your default browser changes back only once you open Defacto again."
        : "Defacto leaves the menu bar. Your default browser stays the same.",
      confirmation: viewModel.models.quitConfirmation,
      close: viewModel.cards.close,
      quit: viewModel.quit,
    )
  }
}
