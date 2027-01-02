//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import CoreGraphics

/// Stands in for everything the panel reads from macOS.
final class SystemMock: BrowserCatalog, DefaultBrowserReader, DefaultBrowserWriter, BrowserIconProvider, BrowserLauncher,
  IconStyleStore, AppIconChanger, LoginItem, DialogPermission
{
  var style = IconStyle.dial
  var isEnabled = false
  var isGranted = false
  var browsers: [Browser] = []
  var defaultIdentifier: String?
  private(set) var openedBrowsers: [Browser] = []
  private(set) var shownBrowsers: [Browser] = []
  let dialogOwnerPath = ""

  func installedBrowsers() -> [Browser] {
    browsers
  }

  func defaultBrowserIdentifier() -> String? {
    defaultIdentifier
  }

  func setDefaultBrowser(_ browser: Browser) async throws {
    defaultIdentifier = browser.id
  }

  func icon(for _: Browser, pixels _: Int) -> CGImage? {
    nil
  }

  func open(_ browser: Browser) {
    openedBrowsers.append(browser)
  }

  func showInFinder(_ browser: Browser) {
    shownBrowsers.append(browser)
  }

  func apply(_: IconStyle) {}

  func restore(_: IconStyle) {}

  func enable() {
    isEnabled = true
  }

  func disable() {
    isEnabled = false
  }

  func request() {}

  func openSettings() {}
}
