//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct TipAction: View {
  let status: TipStatus
  let follow: () -> Void

  var body: some View {
    switch status {
    case let .action(title, symbol):
      ActionButton(title: title, symbol: symbol, action: follow)
        .controlSize(.small)

    case .done:
      Label("Done", symbol: .check)
        .foregroundStyle(Color.accentColor)

    case .nothingToDo:
      EmptyView()
    }
  }
}
