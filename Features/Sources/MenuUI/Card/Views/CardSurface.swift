//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The material behind a card. It fills the card's window, which follows the content's height step by step.
///
/// The window never has the focus, so the content is told to look active. Otherwise its controls would be grey. For the
/// same reason there is no frame around a control that would get the keyboard first.
struct CardSurface<Content: View>: View {
  let content: Content
  let placement: CardPlacement
  let sizeChanged: () -> Void

  var body: some View {
    content
      .fixedSize(horizontal: true, vertical: false)
      .smoothHeight()
      .onGeometryChange(for: CGSize.self, of: \.size) { _ in sizeChanged() }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
      .background(.regularMaterial)
      .environment(\.appearsActive, true)
      .focusEffectDisabled()
      .environment(placement)
  }
}
