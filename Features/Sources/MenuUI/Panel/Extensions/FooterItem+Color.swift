//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import SwiftUI

extension FooterItem {
  /// All four are easy to tell apart.
  var color: PanelColor {
    switch self {
    case .quit: .red
    case .settings: .blue
    case .tips: .lamp
    case .update: .green
    }
  }
}

// MARK: - PanelColor Extension

private extension PanelColor {
  static let lamp = PanelColor(
    bright: .yellow.mix(with: .orange, by: 0.35),
    deep: Color(red: 0.59, green: 0.35, blue: 0),
  )
}
