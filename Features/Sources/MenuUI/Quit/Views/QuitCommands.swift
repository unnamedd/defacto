//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
import SwiftUI

/// Takes the place of the Quit command that macOS gives every app, because that one quits without asking.
public struct QuitCommands: Commands {
  private let viewModel: BrowserPanel.ViewModel

  public init(viewModel: BrowserPanel.ViewModel) {
    self.viewModel = viewModel
  }

  public var body: some Commands {
    CommandGroup(replacing: .appTermination) {
      Button("Quit Defacto") {
        viewModel.quitShortcutPressed(isRepeat: NSApplication.shared.currentEvent?.isRepeatedKey == true)
      }
      .keyboardShortcut(FooterItem.quit.shortcut)
    }
  }
}
