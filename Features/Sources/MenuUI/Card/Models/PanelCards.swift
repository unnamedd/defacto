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

  // MARK: - Properties

  private(set) var opened: PanelCard?
  private(set) var previous: PanelCard?

  /// Whether the card stays on screen when the panel closes, because it guides the user through System Settings.
  private(set) var staysOpen = false

  // MARK: - Private Properties

  @ObservationIgnored private var closing: Task<Void, Never>?
  private let memory: Duration

  // MARK: - Initializer

  init(memory: Duration = .cardMemory) {
    self.memory = memory
  }

  // MARK: - Methods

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

  /// The user is done with the card. The steps for System Settings stay, because they are still needed there.
  func closeUnlessGuiding() {
    if staysOpen == false {
      close()
    }
  }

  /// The panel closed. Someone who comes back soon finds the card again, and later only the browsers.
  func closeLater() {
    closing?.cancel()
    closing = Task { [weak self, memory] in
      try? await Task.sleep(for: memory)

      if Task.isCancelled == false {
        self?.closeUnlessGuiding()
      }
    }
  }

  /// The panel is open again, so its card stays.
  func keep() {
    closing?.cancel()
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
