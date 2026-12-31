//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct TipRow: View {
  private static let tileSide: CGFloat = 22

  let tip: Tip
  let status: TipStatus
  let follow: () -> Void

  var body: some View {
    HStack(alignment: .top, spacing: 10) {
      SymbolTile(symbol: tip.symbol, color: tip.color, side: Self.tileSide)

      VStack(alignment: .leading, spacing: 6) {
        VStack(alignment: .leading, spacing: 2) {
          Text(tip.title)
            .font(.callout.bold())
            .frame(minHeight: Self.tileSide)
            .accessibilityAddTraits(.isHeader)
          Text(tip.text)
            .foregroundStyle(.secondary)
        }

        NumberedSteps(steps: tip.steps)

        TipAction(status: status, follow: follow)
      }
      .font(.callout)
      .fixedSize(horizontal: false, vertical: true)
    }
  }
}
