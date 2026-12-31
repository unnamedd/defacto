//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import MenuBar
import SwiftUI

struct PermissionCard: View {
  @State private var viewModel: ViewModel

  init(confirmation: AutomaticConfirmation, cards: PanelCards) {
    _viewModel = State(initialValue: ViewModel(confirmation: confirmation, cards: cards))
  }

  var body: some View {
    Card(title: "Switch Without Confirming", cards: viewModel.cards) {
      if viewModel.isAllowed {
        PermissionGranted()
      }
      else {
        PermissionGuide(viewModel: viewModel)
      }
    }
    .font(.callout)
    .task(viewModel.watchPermission)
  }
}
