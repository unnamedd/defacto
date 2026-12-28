//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
@testable import MenuUI
import Testing

// MARK: - NameAnimatorTests

@MainActor
final class NameAnimatorTests {

  // MARK: - Private Properties

  private var time = Date(timeIntervalSince1970: 0)
  private lazy var animator = NameAnimator(rhythm: NameRhythm(openings: 3, pause: 60, delay: 0, turn: 0.4, stay: 0)) { [unowned self] in
    time
  }

  // MARK: - Tests

  @Test
  func `waits for enough openings and enough time`() async throws {
    try await open(times: 3)
    #expect(animator.play == nil)

    time += 60
    try await openUntilPlay(number: 1)

    time += 60
    try await open(times: 2)
    #expect(animator.play?.number == 1)

    try await openUntilPlay(number: 2)
  }

  @Test
  func `never moves the same way twice in a row`() async throws {
    try await open(times: 2)
    var last: NameAnimation?

    for number in 1 ... 15 {
      time += 60
      try await openUntilPlay(number: number)
      #expect(animator.play?.animation != last)

      last = animator.play?.animation
      try await open(times: 2)
    }
  }

  @Test
  func `a click moves the name, but not while it is moving`() throws {
    animator.nameClicked()
    let first = try #require(animator.play)

    animator.nameClicked()
    #expect(animator.play == first)

    time += first.animation.duration
    animator.nameClicked()
    #expect(animator.play?.number == 2)
    #expect(animator.play?.animation != first.animation)
  }

  @Test
  func `shows the new browser only while the panel is open`() {
    animator.browserChanged(to: "Firefox")
    #expect(animator.sign.turns == 0)

    animator.panelOpened()
    animator.browserChanged(to: "Firefox")
    #expect(animator.sign.turns == 1)
    #expect(animator.sign.shown == "Firefox")
  }

  @Test
  func `turns from one browser to the next, without the name in between`() {
    animator.panelOpened()
    animator.browserChanged(to: "Firefox")

    time += 0.5
    animator.browserChanged(to: "Safari")
    #expect(animator.sign.turns == 2)
    #expect(animator.sign.browsers == ["Safari", "Firefox"])
  }

  @Test
  func `a quick second switch only changes the side nobody sees yet`() {
    animator.panelOpened()
    animator.browserChanged(to: "Firefox")

    time += 0.1
    animator.browserChanged(to: "Safari")
    #expect(animator.sign.turns == 1)
    #expect(animator.sign.browsers == [nil, "Safari"])
  }

  @Test
  func `turns back to the name after the last browser`() async throws {
    animator.panelOpened()
    animator.browserChanged(to: "Firefox")
    time += 0.5

    for _ in 1 ... 500 where animator.sign.turns == 1 {
      try await Task.sleep(for: .milliseconds(10))
    }

    #expect(animator.sign.turns == 2)
    #expect(animator.sign.shown == nil)
  }
}

// MARK: - Private Methods

private extension NameAnimatorTests {
  func open(times: Int) async throws {
    for _ in 1 ... times {
      animator.panelOpened()
      try await Task.sleep(for: .milliseconds(10))
      animator.panelClosed()
    }
  }

  /// Opens the panel once, and waits as long as a busy computer needs.
  func openUntilPlay(number: Int) async throws {
    animator.panelOpened()

    for _ in 1 ... 500 where animator.play?.number != number {
      try await Task.sleep(for: .milliseconds(10))
    }

    #expect(animator.play?.number == number)
    animator.panelClosed()
  }
}
