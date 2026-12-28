//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

/// Asks before the app quits. The checkbox is the same setting as the switch in Settings.
struct QuitCard: View {
  let cards: PanelCards
  @Bindable var confirmation: QuitConfirmation
  let quitApp: () -> Void

  var body: some View {
    Card(title: "Quit Defacto?", cards: cards) {
      Text("Defacto leaves the menu bar. Your default browser stays the same.")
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
