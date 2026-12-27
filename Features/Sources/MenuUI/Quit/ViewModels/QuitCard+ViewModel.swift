//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Observation

extension QuitCard {
  @MainActor
  @Observable
  final class ViewModel {

    // MARK: - Properties

    /// Counts only if the user really quits. Closing the card changes nothing.
    var stopsAsking = false

    let cards: PanelCards

    // MARK: - Private Properties

    private let confirmation: QuitConfirmation
    private let quitApp: () -> Void

    // MARK: - Initializer

    init(cards: PanelCards, confirmation: QuitConfirmation, quitApp: @escaping () -> Void) {
      self.cards = cards
      self.confirmation = confirmation
      self.quitApp = quitApp
    }

    // MARK: - Methods

    func quit() {
      if stopsAsking {
        confirmation.isNeeded = false
      }

      quitApp()
    }
  }
}
