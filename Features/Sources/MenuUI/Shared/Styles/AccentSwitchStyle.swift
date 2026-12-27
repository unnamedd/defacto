//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A switch in the accent color.
///
/// macOS draws its own switch grey in a window without the focus, and a card never has it.
struct AccentSwitchStyle: ToggleStyle {
  func makeBody(configuration: Configuration) -> some View {
    Button {
      withAnimation(.snappy(duration: 0.2)) {
        configuration.isOn.toggle()
      }
    } label: {
      Capsule()
        .fill(configuration.isOn ? AnyShapeStyle(Color.accentColor) : AnyShapeStyle(.quaternary))
        .overlay(alignment: configuration.isOn ? .trailing : .leading) {
          Capsule()
            .fill(.white)
            .frame(width: 22, height: 16)
            .shadow(color: .black.opacity(0.2), radius: 1, y: 0.5)
            .padding(2)
        }
        .frame(width: 40, height: 20)
        .contentShape(.capsule)
    }
    .buttonStyle(.plain)
    .accessibilityRepresentation {
      Toggle(isOn: configuration.$isOn) {
        configuration.label
      }
    }
  }
}
