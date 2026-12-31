//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// Sits on the edge of a notice, like the button of a macOS notification.
struct NoticeCloseButton: View {
  static let side: CGFloat = 20

  let close: () -> Void

  var body: some View {
    Button(action: close) {
      SymbolIcon(symbol: .cancel, side: 8)
        .fontWeight(.bold)
        .foregroundStyle(.secondary)
        .frame(width: Self.side, height: Self.side)
        .background {
          Circle()
            .fill(.regularMaterial)
            .shadow(color: .black.opacity(0.35), radius: 2.5, y: 1)
        }
        .overlay {
          Circle().strokeBorder(.primary.opacity(0.18), lineWidth: 1)
        }
        .contentShape(.circle)
    }
    .buttonStyle(.plain)
    .accessibilityLabel("Close")
  }
}
