//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Something the app says by itself, in a small bubble that leaves again.
struct Notice {
  let topic: NoticeTopic
  let picture: NoticePicture
  let title: String

  /// Shows a moon next to the title.
  var isChosenByFocus = false

  let detail: String
  let duration: Duration

  /// Runs once the bubble was really on the screen, and not behind an app in full screen. It can run more than once.
  var seen: () -> Void = {}

  /// Runs when the user clicks the bubble.
  let action: () -> Void
}
