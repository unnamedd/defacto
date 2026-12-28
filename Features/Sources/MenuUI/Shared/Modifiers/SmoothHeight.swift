//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - SmoothHeight

/// Measures the content, and moves to its new height when it changes. The first height is there at once.
struct SmoothHeight: ViewModifier {
  @Environment(\.accessibilityReduceMotion) private var isMotionReduced
  @State private var height: CGFloat?

  func body(content: Content) -> some View {
    content
      .fixedSize(horizontal: false, vertical: true)
      .onGeometryChange(for: CGFloat.self, of: \.size.height, action: change)
      .modifier(AnimatedHeight(height: height))
  }
}

// MARK: - Private Methods

private extension SmoothHeight {
  func change(to newHeight: CGFloat) {
    withAnimation(height == nil || isMotionReduced ? nil : .resize) {
      height = newHeight
    }
  }
}
