//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Opens browsers, and shows where they are.
@MainActor
public protocol BrowserLauncher {
  func open(_ browser: Browser)
  func showInFinder(_ browser: Browser)
}
