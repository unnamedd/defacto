//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - ActionButtonStyle

/// Draws an `ActionButton`. It is a little smaller where the control size is small.
struct ActionButtonStyle: ButtonStyle {
  let tint: Color?

  @Environment(\.controlSize) private var controlSize
  @State private var isHovered = false

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .fixedSize()
      .padding(.horizontal, isSmall ? 9 : 12)
      .frame(height: isSmall ? 24 : 28)
      .contentShape(.rect)
      .background(background(isPressed: configuration.isPressed), in: .rect(cornerRadius: isSmall ? 7 : 8))
      .onHover { isHovered = $0 }
      .animation(.easeOut(duration: 0.12), value: isHovered)
  }

  private var isSmall: Bool {
    controlSize == .small
  }
}

// MARK: - Private Methods

private extension ActionButtonStyle {
  func background(isPressed: Bool) -> Color {
    if let tint {
      return tint.opacity(isPressed ? 0.46 : isHovered ? 0.36 : 0.22)
    }

    return .primary.opacity(isPressed ? 0.2 : isHovered ? 0.14 : 0.07)
  }
}
