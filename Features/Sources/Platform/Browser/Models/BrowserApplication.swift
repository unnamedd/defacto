//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

// MARK: - BrowserApplication

/// Reads an application bundle and tells whether it is a web browser.
struct BrowserApplication {
  private static let browsingActivityType = "NSUserActivityTypeBrowsingWeb"

  let applicationURL: URL
  let bundleIdentifier: String?
  let activityTypes: [String]

  /// Other apps, such as terminals, also open web links. Only browsers declare the web browsing activity.
  var browser: Browser? {
    guard let bundleIdentifier, activityTypes.contains(Self.browsingActivityType), isInHiddenFolder == false
    else {
      return nil
    }

    return Browser(
      identifier: bundleIdentifier,
      name: applicationURL.deletingPathExtension().lastPathComponent,
      applicationURL: applicationURL,
    )
  }

  /// Some developer tools keep a private copy of a browser in a hidden folder. The user never installed those.
  private var isInHiddenFolder: Bool {
    applicationURL.pathComponents.contains { $0.hasPrefix(".") }
  }
}

extension BrowserApplication {
  init(applicationURL: URL) {
    let bundle = Bundle(url: applicationURL)

    self.init(
      applicationURL: applicationURL,
      bundleIdentifier: bundle?.bundleIdentifier,
      activityTypes: bundle?.object(forInfoDictionaryKey: "NSUserActivityTypes") as? [String] ?? [],
    )
  }
}
