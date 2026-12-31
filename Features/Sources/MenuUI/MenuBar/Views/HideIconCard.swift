//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import MenuBar
import SwiftUI

/// Tells how to get to the panel before it goes away, because the card disappears with it.
struct HideIconCard: View {
  let cards: PanelCards
  let hideIcon: () -> Void

  var body: some View {
    Card(title: "Hide the Icon?", cards: cards) {
      Text("Defacto keeps running, so a Focus can still change your browser. When you need the panel, **open Defacto again**, for example with Spotlight.")
        .foregroundStyle(.secondary)
        .fixedSize(horizontal: false, vertical: true)

      HStack {
        Spacer()
        ActionButton(title: "Hide Icon", symbol: .hide, tint: .accentColor, action: hideIcon)
      }
    }
    .font(.callout)
  }
}
