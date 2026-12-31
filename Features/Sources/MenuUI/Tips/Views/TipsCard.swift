//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import SwiftUI

struct TipsCard: View {
  let viewModel: ViewModel

  var body: some View {
    Card(title: "Tips", cards: viewModel.cards) {
      CardScrollView(height: 360) {
        ForEach(Tip.allCases, id: \.self) { tip in
          TipRow(tip: tip, status: viewModel.status(of: tip)) { viewModel.follow(tip) }
        }
      }
    }
  }
}
