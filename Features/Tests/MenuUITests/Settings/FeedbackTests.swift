//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import MenuUI
import ReleaseNotes
import Testing

struct FeedbackTests {

  // MARK: - Private Properties

  private let info: AboutInfo

  // MARK: - Initializer

  init() throws {
    info = try AboutInfo(
      name: "Defacto",
      version: "0.1.0",
      build: "18",
      systemVersion: "27.3",
      copyright: "",
      repositoryURL: #require(URL(string: "https://example.com/defacto")),
      changelog: Changelog(markdown: ""),
    )
  }

  // MARK: - Tests

  @Test
  func `opens the page to choose a form, with both versions`() {
    #expect(
      info.feedbackURL.absoluteString
        == "https://example.com/defacto/issues/new/choose?version=0.1.0%20(18)&macos=27.3",
    )
  }

  @Test
  func `the problem form has a field for every value`() throws {
    let form = try String(
      contentsOf: URL(filePath: #filePath)
        .appending(path: "../../../../../.github/ISSUE_TEMPLATE/01-problem.yml")
        .standardizedFileURL,
      encoding: .utf8,
    )
    let components = try #require(URLComponents(url: info.feedbackURL, resolvingAgainstBaseURL: false))

    for item in components.queryItems ?? [] {
      #expect(form.contains("    id: \(item.name)\n"))
    }
  }
}
