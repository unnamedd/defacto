//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension View {
  /// Shows a separate card right below the window that this view is in.
  ///
  /// It closes with that window. A card that `staysOpen` moves into its place instead, until the window is back.
  func attachedCard(
    isPresented: Bool,
    staysOpen: Bool = false,
    gap: CGFloat = 8,
    @ViewBuilder content: () -> some View,
  ) -> some View {
    background {
      AttachedCardAnchor(isPresented: isPresented, staysOpen: staysOpen, gap: gap, content: content())
    }
  }
}
