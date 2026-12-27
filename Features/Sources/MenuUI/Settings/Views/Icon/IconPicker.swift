//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

struct IconPicker: View {
  let appIcon: AppIcon

  var body: some View {
    HStack(spacing: 6) {
      ForEach(IconStyle.allCases, id: \.self) { style in
        IconTile(style: style, isSelected: style == appIcon.style) { appIcon.choose(style) }
      }
    }
    .accessibilityElement(children: .contain)
    .accessibilityLabel("Icon")
  }
}
