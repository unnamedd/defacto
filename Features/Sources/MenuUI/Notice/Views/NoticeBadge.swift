//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Puts a small app icon on the corner of a picture, with a thin gap around it that shows what is behind both.
struct NoticeBadge: ViewModifier {

  // MARK: - Private Properties

  private static let side: CGFloat = 19
  private static let gap: CGFloat = 2
  private static let overhang = CGSize(width: 6, height: 3)

  // MARK: - Properties

  let image: Image

  // MARK: - Body

  func body(content: Content) -> some View {
    content
      .overlay(alignment: .bottomTrailing) {
        RoundedRectangle(cornerRadius: 6.5, style: .continuous)
          .frame(width: Self.side + 2 * Self.gap, height: Self.side + 2 * Self.gap)
          .offset(x: Self.overhang.width + Self.gap, y: Self.overhang.height + Self.gap)
          .blendMode(.destinationOut)
      }
      .compositingGroup()
      .overlay(alignment: .bottomTrailing) {
        image
          .resizable()
          .interpolation(.high)
          .frame(width: Self.side, height: Self.side)
          .offset(Self.overhang)
          .accessibilityHidden(true)
      }
      .padding(.trailing, Self.overhang.width)
  }
}
