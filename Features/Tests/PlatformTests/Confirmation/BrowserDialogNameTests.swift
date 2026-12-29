//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import Platform
import Testing

// MARK: - BrowserDialogNameTests

struct BrowserDialogNameTests {
  @Test
  func `uses the bundle name, as the dialog does, and not the file name`() throws {
    let browser = try makeBrowser(name: "Brave Browser", info: [
      "CFBundleName": "Brave",
      "CFBundleDisplayName": "Brave Browser",
    ])
    defer { try? FileManager.default.removeItem(at: browser.applicationURL.deletingLastPathComponent()) }

    #expect(browser.dialogName == "Brave")
  }

  @Test
  func `falls back to the browser's name when the bundle has none`() throws {
    let browser = try makeBrowser(name: "Helium", info: [:])
    defer { try? FileManager.default.removeItem(at: browser.applicationURL.deletingLastPathComponent()) }

    #expect(browser.dialogName == "Helium")
  }
}

// MARK: - Private Methods

private extension BrowserDialogNameTests {
  /// Creates an application on disk, in a folder of its own.
  func makeBrowser(name: String, info: [String: String]) throws -> Browser {
    let applicationURL = FileManager.default.temporaryDirectory
      .appending(path: UUID().uuidString)
      .appending(path: "\(name).app")
    let contentsURL = applicationURL.appending(path: "Contents")

    try FileManager.default.createDirectory(at: contentsURL, withIntermediateDirectories: true)
    try PropertyListEncoder().encode(info).write(to: contentsURL.appending(path: "Info.plist"))

    return Browser(identifier: name, name: name, applicationURL: applicationURL)
  }
}
