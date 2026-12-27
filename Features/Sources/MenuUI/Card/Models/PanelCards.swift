//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

// MARK: - PanelCards

/// Knows which card the user opened below the panel, and which one they came from.
@MainActor
@Observable
final class PanelCards {
  private(set) var opened: PanelCard?
  private(set) var previous: PanelCard?

  /// Whether the card stays on screen when the panel closes, because it guides the user through System Settings.
  private(set) var staysOpen = false

  func open(_ card: PanelCard) {
    show(card, previous: nil)
  }

  /// Opens a card from the current one, so that the user can go back.
  func push(_ card: PanelCard) {
    show(card, previous: opened)
  }

  func goBack() {
    show(previous, previous: nil)
  }

  func toggle(_ card: PanelCard) {
    if opened == card {
      close()
    }
    else {
      open(card)
    }
  }

  func keepOpen() {
    staysOpen = true
  }

  func close() {
    show(nil, previous: nil)
  }
}

// MARK: - Private Methods

private extension PanelCards {
  func show(_ card: PanelCard?, previous: PanelCard?) {
    opened = card
    self.previous = previous
    staysOpen = false
  }
}
