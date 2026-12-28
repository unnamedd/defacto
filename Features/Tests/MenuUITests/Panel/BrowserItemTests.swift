//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import MenuUI
import Testing

@MainActor
struct BrowserItemTests {
  @Test
  func `opens and shows the browser it stands for`() throws {
    let system = SystemMock()
    system.browsers = try ["Crest", "Firefox"].map {
      try Browser(identifier: $0, name: $0, applicationURL: #require(URL(string: "file:///Applications/\($0).app")))
    }

    let items = try BrowserPanel.ViewModel.mock(system: system).items
    items[0].open()
    items[1].showInFinder()

    #expect(system.openedBrowsers.map(\.name) == ["Crest"])
    #expect(system.shownBrowsers.map(\.name) == ["Firefox"])
  }
}
