//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import CoreGraphics

/// Stands in for everything the panel reads from macOS.
final class SystemMock: BrowserCatalog, DefaultBrowserReader, DefaultBrowserWriter, BrowserIconProvider,
  IconStyleStore, AppIconChanger, LoginItem, DialogPermission
{
  var style = IconStyle.dial
  var isEnabled = false
  var isGranted = false
  let dialogOwnerPath = ""

  func installedBrowsers() -> [Browser] {
    []
  }

  func defaultBrowserIdentifier() -> String? {
    nil
  }

  func setDefaultBrowser(_: Browser) async throws {}

  func icon(for _: Browser) -> CGImage? {
    nil
  }

  func apply(_: IconStyle) {}

  func enable() {
    isEnabled = true
  }

  func disable() {
    isEnabled = false
  }

  func request() {}

  func openSettings() {}
}
