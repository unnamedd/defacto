//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

struct QuitCard: View {
  @State private var viewModel: ViewModel

  init(cards: PanelCards, confirmation: QuitConfirmation, quitApp: @escaping () -> Void) {
    _viewModel = State(initialValue: ViewModel(cards: cards, confirmation: confirmation, quitApp: quitApp))
  }

  var body: some View {
    Card(title: "Quit Defacto?", cards: viewModel.cards) {
      Text("Defacto leaves the menu bar. Your default browser stays the same.")
        .foregroundStyle(.secondary)
        .fixedSize(horizontal: false, vertical: true)

      HStack {
        Toggle("Don’t ask again", isOn: $viewModel.stopsAsking)
          .toggleStyle(AccentCheckboxStyle())
        Spacer()
        ActionButton(title: "Quit", symbol: .power, tint: .accentColor, action: viewModel.quit)
      }
    }
    .font(.callout)
  }
}
