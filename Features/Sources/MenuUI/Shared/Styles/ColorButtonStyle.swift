//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Gives a grey icon its color under the pointer, without a background. The whole label can be clicked.
struct ColorButtonStyle: ButtonStyle {
  let color: Color

  @State private var isHovered = false

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .foregroundStyle(isHovered ? AnyShapeStyle(color) : AnyShapeStyle(.secondary))
      .opacity(configuration.isPressed ? 0.6 : 1)
      .contentShape(.rect)
      .onHover { isHovered = $0 }
      .animation(.easeOut(duration: 0.15), value: isHovered)
  }
}
