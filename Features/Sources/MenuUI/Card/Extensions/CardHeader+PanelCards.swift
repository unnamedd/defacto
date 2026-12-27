import SwiftUI

extension CardHeader {
  /// The header of a card the user opened, which can lead back to the one they came from.
  init(title: LocalizedStringKey, cards: PanelCards) {
    var goBack: (() -> Void)?

    if cards.previous != nil {
      goBack = cards.goBack
    }

    self.init(title: title, goBack: goBack, close: cards.close)
  }
}
