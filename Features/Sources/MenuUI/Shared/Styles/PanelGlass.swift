//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The glass that macOS puts behind the panel of a menu bar icon, for the windows that belong to it.
struct PanelGlass: ViewModifier {
  static let cornerRadius: CGFloat = 16

  func body(content: Content) -> some View {
    content.glassEffect(.regular, in: .rect(cornerRadius: Self.cornerRadius, style: .continuous))
  }
}
