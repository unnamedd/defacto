//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - DefaultCheckmark

/// Marks the default browser.
///
/// When another browser becomes the default, the old mark takes its check back and closes its circle. The new one starts
/// as the old one ends: its circle opens, and then the check is drawn.
struct DefaultCheckmark: View {
  private static let side: CGFloat = 15
  private static let line = StrokeStyle(lineWidth: 1.2, lineCap: .round, lineJoin: .round)

  @Environment(\.accessibilityReduceMotion) private var isMotionReduced

  let isShown: Bool

  var body: some View {
    Circle()
      .fill(Color.accentColor)
      .overlay {
        CheckmarkLine()
          .trim(from: 0, to: isShown || isMotionReduced ? 1 : 0)
          .stroke(.white, style: Self.line)
          .animation(checkAnimation, value: isShown)
      }
      .scaleEffect(isShown || isMotionReduced ? 1 : 0.2)
      .opacity(isShown ? 1 : 0)
      .animation(circleAnimation, value: isShown)
      .frame(width: Self.side, height: Self.side)
      .padding(1)
      .accessibilityHidden(true)
  }
}

// MARK: - Private Methods

private extension DefaultCheckmark {
  var checkAnimation: Animation? {
    if isMotionReduced {
      return nil
    }

    return isShown ? .easeOut(duration: 0.22).delay(0.4) : .easeIn(duration: 0.14)
  }

  var circleAnimation: Animation {
    if isMotionReduced {
      return .easeInOut(duration: 0.2)
    }

    return isShown ? .snappy(duration: 0.25, extraBounce: 0.1).delay(0.22) : .easeIn(duration: 0.16).delay(0.12)
  }
}
