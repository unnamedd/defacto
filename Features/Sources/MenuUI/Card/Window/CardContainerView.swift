//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// Rounds the corners of a card, and keeps SwiftUI from resizing the card’s window by itself.
///
/// SwiftUI does that, without moving smoothly, when its view is the window’s content view. It also animates rounded
/// corners along with the content, so for a moment they would be square.
final class CardContainerView: NSView {
  init(content: NSView, cornerRadius: CGFloat = PanelGlass.cornerRadius) {
    super.init(frame: .zero)
    wantsLayer = true
    layer?.cornerRadius = cornerRadius
    layer?.cornerCurve = .continuous
    layer?.masksToBounds = true
    content.autoresizingMask = [.width, .height]
    addSubview(content)
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    nil
  }
}
