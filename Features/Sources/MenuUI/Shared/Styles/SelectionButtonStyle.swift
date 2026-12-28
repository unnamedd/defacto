//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - SelectionButtonStyle

/// Highlights the selected choice, and the one under the pointer.
struct SelectionButtonStyle: ButtonStyle {
  let isSelected: Bool
  var cornerRadius: CGFloat = 12
  var tint: Color?

  @Environment(\.colorScheme) private var colorScheme
  @State private var isHovered = false

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .contentShape(.rect)
      .background(background(isPressed: configuration.isPressed), in: .rect(cornerRadius: cornerRadius))
      .animation(.easeInOut(duration: 0.3), value: isSelected)
      .onHover { isHovered = $0 }
      .accessibilityAddTraits(isSelected ? .isSelected : [])
  }
}

// MARK: - Private Methods

private extension SelectionButtonStyle {
  func background(isPressed: Bool) -> Color {
    if let tint {
      return highlight(tint, isPressed: isPressed)
    }

    if isSelected {
      return .accentColor.opacity(isPressed ? 0.35 : 0.22)
    }

    return .primary.opacity(isPressed ? 0.14 : isHovered ? 0.07 : 0)
  }

  /// Pale in light mode, so that a deep color stands out from it.
  func highlight(_ tint: Color, isPressed: Bool) -> Color {
    let strength = isPressed ? 1.4 : isSelected ? 1 : isHovered ? 0.8 : 0

    return colorScheme == .dark
      ? tint.opacity(0.22 * strength)
      : tint.mix(with: .white, by: 0.8).opacity(0.6 * strength)
  }
}
