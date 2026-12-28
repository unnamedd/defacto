//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// Supplies the icon of a browser.
@MainActor
public protocol BrowserIconProvider {
  /// - Parameter pixels: The width and height on screen, so that the icon is as sharp as it can be.
  func icon(for browser: Browser, pixels: Int) -> CGImage?
}
