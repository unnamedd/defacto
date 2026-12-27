import Core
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
