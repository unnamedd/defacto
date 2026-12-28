//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
@testable import Platform
import Testing

struct FinderLocationTests {
  @Test
  func `shows Safari in Applications, not in a hidden system folder`() {
    let safari = URL(filePath: "/System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app")

    #expect(safari.inFinder.path == "/Applications/Safari.app")
  }

  @Test(arguments: ["/Users/ana/Applications/Firefox.app", "/System/Volumes/Preboot/Cryptexes/App/Unknown.app"])
  func `other apps are where they are`(path: String) {
    #expect(URL(filePath: path).inFinder.path == path)
  }
}
