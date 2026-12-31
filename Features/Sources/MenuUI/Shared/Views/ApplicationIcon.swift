//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

// MARK: - ApplicationIcon

/// An app's icon, drawn with exactly as many pixels as it gets on this display.
struct ApplicationIcon: View {
  @Environment(\.displayScale) private var displayScale

  let image: (_ pixels: Int) -> CGImage?
  let side: CGFloat

  var body: some View {
    icon
      .resizable()
      .scaledToFit()
      .frame(width: side, height: side)
      .accessibilityHidden(true)
  }
}

// MARK: - Private Methods

private extension ApplicationIcon {
  var icon: Image {
    image(Int((side * displayScale).rounded())).map { Image(decorative: $0, scale: displayScale) }
      ?? Image(symbol: .globe)
  }
}
