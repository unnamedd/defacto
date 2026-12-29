//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

// MARK: - TrackpadSwipe

/// Reads one swipe with two fingers, also when its events arrive in more than one window.
@MainActor
final class TrackpadSwipe {

  // MARK: - Properties

  /// Runs while the fingers move, with how far they moved to the right. Returns whether to go on.
  var moved: (CGFloat) -> Bool = { _ in false }
  var lifted: () -> Void = {}

  // MARK: - Private Properties

  /// A swipe that pushed one notice out must not push the next one out too.
  private var isFollowing = false

  // MARK: - Methods

  /// Only a trackpad reports phases. What still rolls after the fingers left doesn’t count.
  func read(_ event: NSEvent) {
    switch event.phase {
    case .began:
      isFollowing = true
      follow(event)

    case .changed:
      follow(event)

    case .cancelled,
         .ended:
      isFollowing = false
      lifted()

    default:
      break
    }
  }
}

// MARK: - Private Methods

private extension TrackpadSwipe {
  /// Without natural scrolling, the content moves against the fingers.
  func follow(_ event: NSEvent) {
    if isFollowing {
      isFollowing = moved(event.isDirectionInvertedFromDevice ? event.scrollingDeltaX : -event.scrollingDeltaX)
    }
  }
}
