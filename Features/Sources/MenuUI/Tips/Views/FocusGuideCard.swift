//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import MenuBar
import SwiftUI

/// Only the steps of the Focus tip, to follow them next to System Settings.
struct FocusGuideCard: View {
  let viewModel: TipsCard.ViewModel

  var body: some View {
    Card(title: Tip.focus.title, cards: viewModel.cards) {
      NumberedSteps(steps: Tip.focus.steps)

      ActionButton(
        title: "Open Focus Settings",
        symbol: .openElsewhere,
        tint: .accentColor,
        action: viewModel.showFocusSettings,
      )
      .frame(maxWidth: .infinity, alignment: .trailing)
    }
    .font(.callout)
  }
}
