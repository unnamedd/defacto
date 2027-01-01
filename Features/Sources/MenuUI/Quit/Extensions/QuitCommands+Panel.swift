//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings

public extension QuitCommands {
  init(viewModel: BrowserPanel.ViewModel) {
    self.init(title: "Quit Defacto", shortcut: FooterItem.quit.shortcut, quit: viewModel.quitShortcutPressed)
  }
}
