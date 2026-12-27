import Core
import SwiftUI

struct UpdateActionButton: View {
  let action: UpdateAction
  let update: SoftwareUpdate
  let checkForUpdates: () -> Void

  var body: some View {
    ActionButton(title: action.title, symbol: action.symbol, tint: tint, action: perform)
      .frame(maxWidth: .infinity, alignment: .trailing)
  }

  private var tint: Color? {
    action == .cancel ? nil : .accentColor
  }

  private func perform() {
    switch action {
    case .cancel: update.declineStep()
    case .install: update.acceptStep()
    case .retry: checkForUpdates()
    }
  }
}
