//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics
@testable import MenuUI
import Testing

struct HangingPanelPlacementTests {

  // MARK: - Private Properties

  private let area = CGRect(x: 0, y: 0, width: 1000, height: 770)
  private let size = CGSize(width: 310, height: 200)

  // MARK: - Tests

  @Test
  func `hangs from the left edge of the icon`() {
    let icon = CGRect(x: 400, y: 770, width: 36, height: 30)
    let frame = HangingPanelPlacement(icon: icon, area: area).frame(for: size)

    #expect(frame == CGRect(x: 400, y: 568, width: 310, height: 200))
  }

  @Test
  func `stays on the screen when the icon is close to the edge`() {
    let icon = CGRect(x: 950, y: 770, width: 36, height: 30)
    let frame = HangingPanelPlacement(icon: icon, area: area).frame(for: size)

    #expect(frame.maxX == 992)
  }

  @Test
  func `goes to the top right corner when there is no room for the icon`() {
    let frame = HangingPanelPlacement(icon: nil, area: area).frame(for: size)

    #expect(frame.maxX == 992)
    #expect(frame.maxY == 762)
  }
}
