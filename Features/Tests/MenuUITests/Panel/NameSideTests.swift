//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import MenuUI
import Testing

struct NameSideTests {
  @Test(arguments: [0.0, 1, 2, 7], [true, false])
  func `a sign at rest shows one side, straight and readable`(turns: Double, isMotionReduced: Bool) {
    let front = NameSide(isBack: false, turns: turns, isMotionReduced: isMotionReduced)
    let back = NameSide(isBack: true, turns: turns, isMotionReduced: isMotionReduced)
    let shown = turns.truncatingRemainder(dividingBy: 2) == 0 ? front : back

    #expect(shown.angle == 0)
    #expect(shown.opacity == 1)
    #expect(front.opacity + back.opacity == 1)
  }

  @Test
  func `the sides change when the sign stands on its edge`() {
    #expect(NameSide(isBack: false, turns: 0.49, isMotionReduced: false).opacity == 1)
    #expect(NameSide(isBack: true, turns: 0.49, isMotionReduced: false).opacity == 0)
    #expect(NameSide(isBack: false, turns: 0.51, isMotionReduced: false).opacity == 0)
    #expect(NameSide(isBack: true, turns: 0.51, isMotionReduced: false).opacity == 1)
  }

  @Test
  func `without motion the texts only fade`() {
    #expect(NameSide(isBack: false, turns: 0.25, isMotionReduced: true) == NameSide(isBack: false, turns: 1.75, isMotionReduced: true))
    #expect(NameSide(isBack: false, turns: 0.25, isMotionReduced: true).opacity == 0.5)
    #expect(NameSide(isBack: false, turns: 0.25, isMotionReduced: true).angle == 0)
  }
}
