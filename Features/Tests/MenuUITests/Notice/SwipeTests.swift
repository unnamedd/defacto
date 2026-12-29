//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
@testable import MenuUI
import Testing

// MARK: - SwipeTests

struct SwipeTests {

  // MARK: - Private Properties

  private var swipe = Swipe(pointOfNoReturn: 50, at: 0)

  // MARK: - Tests

  @Test(arguments: [2.0, 15.0])
  mutating func `pushes the notice out, slow or fast`(step: Double) {
    move(by: step, times: Int(20 / step))
    #expect(swipe.isLeaving)
  }

  @Test
  mutating func `needs no hand anymore after a while`() {
    move(by: 10, times: 5)
    #expect(swipe.isFarEnough == false)

    swipe.move(by: 10, at: 0.06)
    #expect(swipe.isFarEnough)
  }

  @Test
  mutating func `brings the notice back with the hand`() {
    swipe.move(by: 30, at: 0.01)
    swipe.move(by: -8, at: 0.02)
    swipe.move(by: -8, at: 0.03)

    #expect(swipe.offset == 14)
    #expect(swipe.isLeaving == false)
  }

  @Test
  mutating func `a tiny movement and the left are no way out`() {
    swipe.move(by: 5, at: 0.01)
    #expect(swipe.isLeaving == false)

    swipe.move(by: -105, at: 0.02)
    #expect(swipe.offset == -12)
    #expect(swipe.isLeaving == false)
  }

  @Test
  mutating func `knows the speed of the hand, and forgets it when the hand rests`() {
    move(by: 5, times: 20)

    #expect(abs(swipe.speed(at: 0.2) - 500) < 60)
    #expect(swipe.speed(at: 0.4) == 0)
  }

  @Test
  func `goes on at the speed of a fast hand`() {
    let exit = SwipeExit(distance: 200, speed: 1000)

    #expect(abs(exit.duration - 0.2) < 0.001)
    #expect(exit.start == 1)
  }

  @Test(arguments: [0.0, 100.0])
  func `gets faster after a slow hand`(speed: Double) {
    let exit = SwipeExit(distance: 200, speed: speed)

    #expect(exit.duration == 0.6)
    #expect(exit.start < 0.5)
  }
}

// MARK: - Private Methods

private extension SwipeTests {
  /// One step every hundredth of a second.
  mutating func move(by step: Double, times: Int) {
    for number in 1 ... times {
      swipe.move(by: step, at: Double(number) / 100)
    }
  }
}
