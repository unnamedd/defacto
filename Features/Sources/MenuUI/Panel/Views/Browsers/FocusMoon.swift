//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// Marks the browser that the active Focus chose. It has the size of the checkmark, and a color like the Focus tip.
struct FocusMoon: View {
  private static let side: CGFloat = 15

  /// macOS mixes its own indigo with what is behind it, and half of the circle is over the icon.
  private static let color = Color(red: 0.42, green: 0.37, blue: 0.93)

  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let isShown: Bool

  var body: some View {
    SymbolIcon(symbol: .moon, side: 9)
      .foregroundStyle(.white)
      .frame(width: Self.side, height: Self.side)
      .background(Self.color, in: .circle)
      .scaleEffect(isShown || isMotionReduced ? 1 : 0.2)
      .opacity(isShown ? 1 : 0)
      .animation(isShown ? .snappy(duration: 0.3, extraBounce: 0.1) : .easeIn(duration: 0.16), value: isShown)
      .padding(1)
      .accessibilityHidden(true)
  }
}
