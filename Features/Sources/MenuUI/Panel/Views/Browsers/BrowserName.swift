//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// A browser's name, with a crossed-out eye if the user hid the browser and it is there only as the default one.
struct BrowserName: View {
  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let name: String
  let isHidden: Bool

  var body: some View {
    HStack(spacing: 4) {
      if isHidden {
        Image(symbol: .hideFilled)
          .font(.subheadline)
          .foregroundStyle(.secondary)
          .accessibilityHidden(true)
          .transition(isMotionReduced ? .opacity : .pop)
      }

      Text(name)
        .font(.callout)
        .lineLimit(1)
    }
    .animation(isMotionReduced ? nil : .resize, value: isHidden)
  }
}
