//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Moves from side to side while nobody knows how long something takes.
struct WaitingBar: View {
  private static let length = 0.3
  private static let speed = 2.2

  var body: some View {
    TimelineView(.animation) { timeline in
      let wave = sin(timeline.date.timeIntervalSinceReferenceDate * Self.speed)
      AccentBar(start: (wave + 1) / 2 * (1 - Self.length), length: Self.length)
    }
  }
}
