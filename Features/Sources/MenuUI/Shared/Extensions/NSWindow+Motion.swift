//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

extension NSWindow {
  /// Moves the window at once. An animation that is still running would put it back, so a new one without a duration
  /// takes its place.
  func place(at frame: CGRect) {
    NSAnimationContext.runAnimationGroup { context in
      context.duration = 0
      animator().setFrame(frame, display: true)
    }
    setFrame(frame, display: true)
  }

  func move(
    to frame: CGRect,
    alpha: CGFloat,
    duration: TimeInterval,
    curve: CAMediaTimingFunction,
    completion: @escaping @MainActor () -> Void,
  ) {
    NSAnimationContext.runAnimationGroup { context in
      context.duration = duration
      context.timingFunction = curve
      animator().setFrame(frame, display: true)
      animator().alphaValue = alpha
    } completionHandler: {
      MainActor.assumeIsolated(completion)
    }
  }
}
