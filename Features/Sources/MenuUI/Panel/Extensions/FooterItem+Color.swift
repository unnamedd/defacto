//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension FooterItem {
  /// The color under the pointer, and while the card is open. All four are easy to tell apart.
  ///
  /// The wallpaper shines through the panel and makes it a medium grey in light mode, where bright colors are hard to
  /// see. The ones for light mode are deeper.
  func color(in scheme: ColorScheme) -> Color {
    scheme == .dark ? brightColor : deepColor
  }
}

// MARK: - Private Methods

private extension FooterItem {
  var brightColor: Color {
    switch self {
    case .quit: .red
    case .settings: .blue
    case .tips: .yellow.mix(with: .orange, by: 0.35)
    case .update: .green
    }
  }

  var deepColor: Color {
    switch self {
    case .quit: Color(red: 0.73, green: 0.12, blue: 0.16)
    case .settings: Color(red: 0.08, green: 0.35, blue: 0.71)
    case .tips: Color(red: 0.59, green: 0.35, blue: 0)
    case .update: Color(red: 0, green: 0.45, blue: 0.22)
    }
  }
}
