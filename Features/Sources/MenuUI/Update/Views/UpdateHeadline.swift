//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct UpdateHeadline: View {
  let message: UpdateMessage

  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      Image(symbol: message.symbol)
        .font(.title)
        .foregroundStyle(Color.accentColor)
        .frame(width: 34)
        .contentTransition(.symbolEffect(.replace))
        .accessibilityHidden(true)

      VStack(alignment: .leading, spacing: 3) {
        Text(message.title)
          .font(.headline)
        Text(message.detail)
          .font(.callout)
          .foregroundStyle(.secondary)
          .monospacedDigit()
          .fixedSize(horizontal: false, vertical: true)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
  }
}
