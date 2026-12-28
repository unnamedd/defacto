//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import Observation

// MARK: - NameAnimator

/// Decides when the app's name moves: now and then, never on every opening.
@MainActor
@Observable
final class NameAnimator {

  // MARK: - Properties

  let rhythm: NameRhythm
  private(set) var play: NamePlay?
  private(set) var sign = NameSign()

  // MARK: - Private Properties

  @ObservationIgnored private var openings = 0
  @ObservationIgnored private var isPanelOpen = false
  @ObservationIgnored private var lastTime: Date
  @ObservationIgnored private var lastTurn = Date.distantPast
  @ObservationIgnored private var end = Date.distantPast
  @ObservationIgnored private var waiting: Task<Void, Never>?
  @ObservationIgnored private var returning: Task<Void, Never>?

  private let now: () -> Date

  // MARK: - Initializer

  init(rhythm: NameRhythm = .calm, now: @escaping () -> Date = Date.init) {
    self.rhythm = rhythm
    self.now = now
    lastTime = now()
  }

  // MARK: - Methods

  func panelOpened() {
    isPanelOpen = true
    openings += 1

    if openings >= rhythm.openings, now().timeIntervalSince(lastTime) >= rhythm.pause {
      waiting = after(rhythm.delay) { $0.surprise() }
    }
  }

  /// Someone who leaves before the name moved gets to see it the next time.
  func panelClosed() {
    isPanelOpen = false
    waiting?.cancel()
  }

  /// A small secret for whoever clicks the name. Another click has to wait until the name is still again.
  func nameClicked() {
    if now() >= end {
      waiting?.cancel()
      surprise()
    }
  }

  /// Turns from whatever the sign shows to the new default browser, if someone is looking, and later back to the name.
  func browserChanged(to browser: String) {
    guard isPanelOpen
    else {
      return
    }

    waiting?.cancel()
    returning?.cancel()
    turn(to: browser)

    end = now().addingTimeInterval(rhythm.turn + rhythm.stay + rhythm.turn)
    returning = after(rhythm.turn + rhythm.stay) { $0.turn(to: nil) }
  }

  func start(_ animation: NameAnimation) {
    end = now().addingTimeInterval(animation.duration)
    play = NamePlay(animation: animation, number: (play?.number ?? 0) + 1)
  }
}

// MARK: - Private Methods

private extension NameAnimator {
  /// Any animation except the one that came last.
  func surprise() {
    openings = 0
    lastTime = now()

    if let animation = NameAnimation.allCases.filter({ $0 != play?.animation }).randomElement() {
      start(animation)
    }
  }

  /// In the first half of a turn the next side is still out of sight, so it can change without another turn.
  func turn(to browser: String?) {
    if now().timeIntervalSince(lastTurn) < rhythm.turn / 2 {
      sign.replace(with: browser)
    }
    else {
      lastTurn = now()
      sign.turn(to: browser)
    }
  }

  func after(_ seconds: TimeInterval, perform action: @escaping (NameAnimator) -> Void) -> Task<Void, Never> {
    Task { [weak self] in
      try? await Task.sleep(for: .seconds(seconds))

      if let self, Task.isCancelled == false {
        action(self)
      }
    }
  }
}
