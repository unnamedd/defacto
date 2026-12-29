//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// Puts a panel where macOS puts the one of a menu bar icon: at the icon’s left edge, right below it.
struct HangingPanelPlacement {

  // MARK: - Private Properties

  private static let overlap: CGFloat = 2
  private static let margin: CGFloat = 8

  // MARK: - Properties

  /// There is none if macOS has no room for the icon.
  let icon: CGRect?

  /// The part of the screen below the menu bar.
  let area: CGRect

  // MARK: - Methods

  func frame(for size: CGSize) -> CGRect {
    let rightmost = area.maxX - size.width - Self.margin
    let left = max(area.minX + Self.margin, min(icon?.minX ?? rightmost, rightmost))
    let top = icon.map { $0.minY - Self.overlap } ?? area.maxY - Self.margin

    return CGRect(x: left, y: top - size.height, width: size.width, height: size.height)
  }
}
