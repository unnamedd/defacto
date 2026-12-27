import Core
import Observation

extension QuitCard {
  @MainActor
  @Observable
  final class ViewModel {
    /// Counts only if the user really quits. Closing the card changes nothing.
    var stopsAsking = false

    let cards: PanelCards

    private let confirmation: QuitConfirmation
    private let quitApp: () -> Void

    init(cards: PanelCards, confirmation: QuitConfirmation, quitApp: @escaping () -> Void) {
      self.cards = cards
      self.confirmation = confirmation
      self.quitApp = quitApp
    }

    func quit() {
      if stopsAsking {
        confirmation.isNeeded = false
      }

      quitApp()
    }
  }
}
