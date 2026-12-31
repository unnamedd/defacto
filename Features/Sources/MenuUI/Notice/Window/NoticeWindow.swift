//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem

// MARK: - NoticeWindow

/// A window for a notice. It never takes the keyboard, and it slides out from under the menu bar.
///
/// It is in every space except the ones of apps in full screen, so that it doesn’t disturb a film or a presentation.
final class NoticeWindow: BorderlessPanel {

  // MARK: - Private Properties

  private let trackpad: TrackpadSwipe

  // MARK: - Computed Properties

  override var canBecomeKey: Bool {
    false
  }

  // MARK: - Initializer

  init(trackpad: TrackpadSwipe) {
    self.trackpad = trackpad
    super.init(level: .floating, collectionBehavior: [.canJoinAllSpaces, .fullScreenNone, .ignoresCycle])
    // The bubble has its own. The one from macOS gets a jagged edge around the soft shadow of the close button.
    hasShadow = false
  }

  // MARK: - Methods

  /// macOS would push the window down until all of it is below the menu bar, also the empty room around the bubble.
  override func constrainFrameRect(_ frameRect: NSRect, to _: NSScreen?) -> NSRect {
    frameRect
  }

  override func scrollWheel(with event: NSEvent) {
    trackpad.read(event)
  }
}

extension NoticeWindow {
  /// Stays where the bubble was while a swipe moves it away. macOS sends a swipe to whatever is under the pointer, so
  /// the rest of it would go to another app.
  static func catcher(for trackpad: TrackpadSwipe) -> NoticeWindow {
    let window = NoticeWindow(trackpad: trackpad)
    // Without this, macOS ignores a window where nothing is drawn.
    window.ignoresMouseEvents = false
    return window
  }
}
