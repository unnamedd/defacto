//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A progress bar in the accent color. macOS draws its own one grey in a window without the focus.
struct AccentBarStyle: ProgressViewStyle {
  func makeBody(configuration: Configuration) -> some View {
    Capsule()
      .fill(.quaternary)
      .overlay {
        if let fraction = configuration.fractionCompleted {
          AccentBar(start: 0, length: fraction)
            .animation(.smooth, value: fraction)
        }
        else {
          WaitingBar()
        }
      }
      .clipShape(.capsule)
      .frame(height: 6)
      .accessibilityRepresentation {
        ProgressView(value: configuration.fractionCompleted)
      }
  }
}
