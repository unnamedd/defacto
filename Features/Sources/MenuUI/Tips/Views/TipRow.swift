//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct TipRow: View {
  let tip: Tip
  let status: TipStatus
  let follow: () -> Void

  var body: some View {
    HStack(alignment: .top, spacing: 10) {
      Image(symbol: tip.symbol)
        .foregroundStyle(Color.accentColor)
        .frame(width: 20)
        .accessibilityHidden(true)

      VStack(alignment: .leading, spacing: 6) {
        Text(tip.title)
          .font(.callout.bold())
          .accessibilityAddTraits(.isHeader)
        Text(tip.text)
          .foregroundStyle(.secondary)

        NumberedSteps(steps: tip.steps)

        TipAction(status: status, follow: follow)
      }
      .font(.callout)
      .fixedSize(horizontal: false, vertical: true)
    }
  }
}
