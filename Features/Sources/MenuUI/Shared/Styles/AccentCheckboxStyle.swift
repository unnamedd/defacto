//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A checkbox in the accent color. macOS draws its own one grey in a window without the focus.
struct AccentCheckboxStyle: ToggleStyle {
  func makeBody(configuration: Configuration) -> some View {
    Button {
      configuration.isOn.toggle()
    } label: {
      HStack(spacing: 6) {
        CheckboxMark(isOn: configuration.isOn)
        configuration.label
      }
      .contentShape(.rect)
    }
    .buttonStyle(.plain)
    .accessibilityRepresentation {
      Toggle(isOn: configuration.$isOn) {
        configuration.label
      }
    }
  }
}
