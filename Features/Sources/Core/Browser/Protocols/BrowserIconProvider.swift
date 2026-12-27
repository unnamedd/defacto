//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// Supplies the icon of a browser.
@MainActor
public protocol BrowserIconProvider {
  func icon(for browser: Browser) -> CGImage?
}
