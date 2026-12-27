//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The box of a checkbox. The color grows into it, and the checkmark follows with a small bounce.
struct CheckboxMark: View {
  private static let side: CGFloat = 16
  private static let shape = RoundedRectangle(cornerRadius: 5)

  let isOn: Bool

  var body: some View {
    Self.shape
      .fill(.quaternary)
      .strokeBorder(.tertiary, lineWidth: isOn ? 0 : 1)
      .overlay {
        Self.shape
          .fill(Color.accentColor)
          .scaleEffect(isOn ? 1 : 0.4)
          .opacity(isOn ? 1 : 0)
          .animation(.smooth(duration: 0.25), value: isOn)
      }
      .overlay {
        Image(symbol: .checkmark)
          .font(.system(size: 9, weight: .heavy))
          .foregroundStyle(.white)
          .scaleEffect(isOn ? 1 : 0.2)
          .opacity(isOn ? 1 : 0)
          .animation(.bouncy(duration: 0.35, extraBounce: 0.1), value: isOn)
      }
      .frame(width: Self.side, height: Self.side)
  }
}
