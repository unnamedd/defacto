//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - AnimatedName

/// The app's name, which moves a little now and then, and turns over to show a new default browser.
struct AnimatedName: View {
  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let name: String
  let animator: NameAnimator

  var body: some View {
    KeyframeAnimator(initialValue: 1, trigger: animator.play?.number) { progress in
      ZStack {
        side(isBack: false, progress: progress)
        side(isBack: true, progress: progress)
      }
    } keyframes: { _ in
      MoveKeyframe(0)
      LinearKeyframe(1, duration: animator.play?.animation.duration ?? 0)
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(Text(verbatim: name))
    .accessibilityAddTraits(.isHeader)
  }
}

// MARK: - Private Methods

private extension AnimatedName {
  /// Only the turn is animated here. The text itself has to change at once, while its side is out of sight.
  func side(isBack: Bool, progress: Double) -> some View {
    let browser = animator.sign.browsers[isBack ? 1 : 0]

    let renderer = NameRenderer(
      animation: browser == nil ? animation : nil,
      progress: progress,
      isBack: isBack,
      isMotionReduced: isMotionReduced,
      turns: Double(animator.sign.turns),
    )

    return Text(verbatim: browser ?? name)
      .animation(.easeInOut(duration: animator.rhythm.turn)) { $0.textRenderer(renderer) }
  }

  var animation: NameAnimation? {
    isMotionReduced ? .breathe : animator.play?.animation
  }
}
