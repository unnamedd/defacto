//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import Testing

struct ChangelogTests {
  @Test
  func `reads versions, kinds of changes and long lines`() {
    let changelog = Changelog(markdown: """
    # Changelog

    An introduction.
    - Not a change

    ## v0.2.0

    ### New

    - One thing that needs
      two lines
    - Another

    ### Fixed

    - A bug

    ## v0.1.0

    - The first version
    """)

    #expect(changelog.releases == [
      Changelog.Release(title: "v0.2.0", sections: [
        Changelog.Section(title: "New", changes: ["One thing that needs two lines", "Another"]),
        Changelog.Section(title: "Fixed", changes: ["A bug"]),
      ]),
      Changelog.Release(title: "v0.1.0", sections: [
        Changelog.Section(title: "", changes: ["The first version"]),
      ]),
    ])
  }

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
