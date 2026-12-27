//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The title of a card, with the ways to leave it.
struct CardHeader: View {
  /// Stays the same as long as the card is there, so that the arrow doesn’t vanish while the card is leaving.
  @State private var goBack: (() -> Void)?

  @Environment(CardPlacement.self) private var placement: CardPlacement?

  private let title: LocalizedStringKey
  private let close: (() -> Void)?

  init(title: LocalizedStringKey, goBack: (() -> Void)? = nil, close: (() -> Void)?) {
    _goBack = State(initialValue: goBack)
    self.title = title
    self.close = close
  }

  var body: some View {
    HStack(spacing: 2) {
      if let goBack, canGoBack {
        IconButton(title: "Back", symbol: .back, side: 24, action: goBack)
          .fontWeight(.semibold)
          .padding(.leading, -7)
      }

      Text(title)
        .font(.headline)
        .accessibilityAddTraits(.isHeader)
      Spacer()

      if let close {
        IconButton(title: "Close", symbol: .close, side: 24, action: close)
          .foregroundStyle(.secondary)
          .padding(.trailing, -5)
      }
    }
    .frame(height: 16)
  }

  /// The other cards need the panel, so there is no way back while it is closed.
  private var canGoBack: Bool {
    placement?.isAlone != true
  }
}
