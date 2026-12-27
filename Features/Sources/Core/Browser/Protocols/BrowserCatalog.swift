//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Lists the browsers installed on this Mac.
@MainActor
public protocol BrowserCatalog {
  func installedBrowsers() -> [Browser]
}
