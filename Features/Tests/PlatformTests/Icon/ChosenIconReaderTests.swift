//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import Platform
import Testing

struct ChosenIconReaderTests {
  @Test
  func `finds the name of the chosen icon in an app's settings`() {
    let settings: [String: Any] = [
      "crest.appearance.appIcon": "CrestDragon",
      "crest.appearance.appIconAppearance": "system",
      "crest.folders.iconOnly": 0,
      "other.AppIcon": "",
    ]

    #expect(ChosenIconReader.imageNames(in: settings) == ["CrestDragon"])
  }
}
