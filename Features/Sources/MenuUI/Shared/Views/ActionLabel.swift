//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The icon and title of an `ActionButton`.
struct ActionLabel: View {
  let title: LocalizedStringKey
  let symbol: Symbol
  let iconColor: Color

  var body: some View {
    HStack(spacing: 6) {
      SymbolIcon(symbol: symbol, side: 12)
        .foregroundStyle(iconColor)
        .accessibilityHidden(true)
      Text(title)
    }
    .font(.callout.weight(.semibold))
  }
}
