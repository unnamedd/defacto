//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import MenuBar
import SwiftUI

// MARK: - QuitCard

/// Asks before the app quits. The checkbox is the same setting as the switch in Settings.
///
/// macOS doesn’t start the app when a Focus ends, so the card says so while there is a browser to go back to.
struct QuitCard: View {
  let cards: PanelCards
  @Bindable var confirmation: QuitConfirmation
  let changesBackAfterFocus: Bool
  let quitApp: () -> Void

  var body: some View {
    Card(title: "Quit Defacto?", cards: cards) {
      message
        .foregroundStyle(.secondary)
        .fixedSize(horizontal: false, vertical: true)

      HStack {
        Toggle("Ask Before Quitting", isOn: $confirmation.isNeeded)
          .toggleStyle(AccentCheckboxStyle())
        Spacer()
        ActionButton(title: "Quit", symbol: .power, tint: .accentColor, action: quitApp)
      }
    }
    .font(.callout)
  }
}

// MARK: - Private Methods

private extension QuitCard {
  var message: Text {
    changesBackAfterFocus
      ? Text("When your Focus ends, your default browser changes back only once you open Defacto again.")
      : Text("Defacto leaves the menu bar. Your default browser stays the same.")
  }
}
