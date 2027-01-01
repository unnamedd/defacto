//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics
import MenuBar
@testable import MenuUI
import Testing

struct NameAnimationTests {
  private let widths: [CGFloat] = [9, 7, 4, 7, 6, 4, 7]

  @Test(arguments: NameAnimation.allCases, [0.0, 1.0])
  func `starts and ends with every letter in its place`(animation: NameAnimation, progress: Double) {
    for pose in animation.poses(widths: widths, progress: progress) {
      #expect(abs(pose.offset.width) < 0.01)
      #expect(abs(pose.offset.height) < 0.01)
      #expect(abs(pose.height - 1) < 0.01)
      #expect(abs(pose.opacity - 1) < 0.01)
    }
  }

  @Test(arguments: NameAnimation.allCases)
  func `never moves a letter far up or down`(animation: NameAnimation) {
    for step in 0 ... 100 {
      for pose in animation.poses(widths: widths, progress: Double(step) / 100) {
        #expect(abs(pose.offset.height) <= 2)
      }
    }
  }

  @Test
  func `the flip shows the name from behind and comes back`() {
    #expect(NameAnimation.flip.angle(progress: 0) == 0)
    #expect(NameAnimation.flip.angle(progress: 0.5) == .pi)
    #expect(NameAnimation.flip.angle(progress: 1) == 0)
  }

  @Test
  func `the typo swaps the c and the t`() {
    let poses = NameAnimation.typo.poses(widths: widths, progress: 0.5)

    #expect(poses[4].offset.width == widths[5])
    #expect(poses[5].offset.width == -widths[4])
  }

  @Test
  func `a short name has no letters to swap`() {
    #expect(NameAnimation.typo.poses(widths: [9, 7], progress: 0.5) == [.rest, .rest])
  }
}
