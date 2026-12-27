//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - LinkButtonStyle

/// A button that is only text, in the accent color. It lights up under the pointer.
struct LinkButtonStyle: ButtonStyle {
  /// The highlight is wider than the text. Moving the button by this much keeps the text aligned with what is above it.
  static let inset: CGFloat = 7

  @State private var isHovered = false

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .foregroundStyle(Color.accentColor)
      .padding(.horizontal, Self.inset)
      .padding(.vertical, 4)
      .contentShape(.rect)
      .background(Color.accentColor.opacity(opacity(isPressed: configuration.isPressed)), in: .rect(cornerRadius: 7))
      .onHover { isHovered = $0 }
      .animation(.easeOut(duration: 0.12), value: isHovered)
  }
}

// MARK: - Private Methods

private extension LinkButtonStyle {
  func opacity(isPressed: Bool) -> Double {
    isPressed ? 0.3 : isHovered ? 0.18 : 0
  }
}
