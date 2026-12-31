//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import MenuUI
import ReleaseNotes

extension AboutInfo {
  static let defacto = AboutInfo(
    name: Bundle.main.text(for: "CFBundleName"),
    version: Bundle.main.text(for: "CFBundleShortVersionString"),
    build: Bundle.main.text(for: "CFBundleVersion"),
    systemVersion: ProcessInfo.processInfo.systemVersion,
    copyright: Bundle.main.text(for: "NSHumanReadableCopyright"),
    repositoryURL: URL(string: "https://github.com/unnamedd/defacto") ?? Bundle.main.bundleURL,
    changelog: Changelog(markdown: Bundle.main.contents(of: "CHANGELOG.md")),
  )
}

// MARK: - Bundle Extension

private extension Bundle {
  func text(for key: String) -> String {
    object(forInfoDictionaryKey: key) as? String ?? ""
  }

  func contents(of file: String) -> String {
    url(forResource: file, withExtension: nil).flatMap { try? String(contentsOf: $0, encoding: .utf8) } ?? ""
  }
}
