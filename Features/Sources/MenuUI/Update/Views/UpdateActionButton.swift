//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

// MARK: - UpdateActionButton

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
}

// MARK: - Private Methods

private extension UpdateActionButton {
  func perform() {
    switch action {
    case .cancel: update.declineStep()
    case .install: update.acceptStep()
    case .retry: checkForUpdates()
    }
  }
}
