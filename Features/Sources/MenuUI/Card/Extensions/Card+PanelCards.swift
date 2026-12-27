import SwiftUI

extension Card {
  /// A card the user opened, which can lead back to the one they came from.
  init(title: LocalizedStringKey, cards: PanelCards, @ViewBuilder content: () -> Content) {
    self.init(header: CardHeader(title: title, cards: cards), content: content)
  }
}
