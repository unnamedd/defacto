//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import ReleaseNotes
import Testing

struct ChangelogFileTests {
  /// The app shows this file, so a mistake in it should fail here first.
  @Test
  func `the app's own changelog can be read`() throws {
    let root = (0 ..< 5).reduce(URL(filePath: #filePath)) { url, _ in url.deletingLastPathComponent() }
    let changelog = try Changelog(markdown: String(contentsOf: root.appending(path: "CHANGELOG.md"), encoding: .utf8))

    #expect(changelog.releases.isEmpty == false)

    for section in changelog.releases.flatMap(\.sections) {
      #expect(["New", "Improved", "Fixed"].contains(section.title))
      #expect(section.changes.isEmpty == false)
    }
  }
}
