//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import SwiftUI

extension Card {
  /// A card that the user opened, and can close.
  init(title: LocalizedStringKey, cards: PanelCards, @ViewBuilder content: () -> Content) {
    self.init(header: CardHeader(title: title, close: cards.close), content: content)
  }
}
