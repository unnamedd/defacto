//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics
import Foundation

// MARK: - Swipe

/// A movement that pushes a notice off the screen, to the right.
struct Swipe {

  // MARK: - Private Properties

  /// Less than this can happen by accident.
  private static let start: CGFloat = 10

  /// The speed of the hand is the one it had in this time, so a hand that rests has none.
  private static let memory: TimeInterval = 0.1
  private static let shortestTime: TimeInterval = 0.016

  private let pointOfNoReturn: CGFloat
  private let beginning: TimeInterval
  private var moves: [(time: TimeInterval, distance: CGFloat)] = []
  private var distance: CGFloat = 0
  private var trend: CGFloat = 0

  // MARK: - Computed Properties

  /// Follows the hand to the right, and hardly gives way to the left.
  var offset: CGFloat {
    distance > 0 ? distance : distance * 0.12
  }

  /// Whether the notice leaves when the hand lets go. It stays if the hand was on its way back.
  var isLeaving: Bool {
    distance > Self.start && trend > -1
  }

  /// Whether the notice leaves without waiting for the hand.
  var isFarEnough: Bool {
    distance > pointOfNoReturn
  }

  // MARK: - Initializer

  init(pointOfNoReturn: CGFloat, at time: TimeInterval) {
    self.pointOfNoReturn = pointOfNoReturn
    beginning = time
  }

  // MARK: - Methods

  mutating func move(by delta: CGFloat, at time: TimeInterval) {
    moves.removeAll { time - $0.time > Self.memory }
    moves.append((time, delta))
    distance += delta
    trend = (trend + delta) / 2
  }

  /// In points per second.
  func speed(at time: TimeInterval) -> CGFloat {
    let recent = moves.filter { time - $0.time <= Self.memory }.reduce(0) { $0 + $1.distance }
    return recent / min(max(time - beginning, Self.shortestTime), Self.memory)
  }
}
