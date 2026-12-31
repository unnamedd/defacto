//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

struct IconTile: View {
  let style: IconStyle
  let isSelected: Bool
  let select: () -> Void

  var body: some View {
    Button(action: select) {
      VStack(spacing: 6) {
        style.artwork
          .resizable()
          .frame(width: 52, height: 52)
          .accessibilityHidden(true)

        Text(style.title)
          .font(.caption)
          .lineLimit(1)
          .fixedSize()
      }
      .padding(.vertical, 8)
      .frame(maxWidth: .infinity)
    }
    .buttonStyle(SelectionButtonStyle(isSelected: isSelected))
  }
}
