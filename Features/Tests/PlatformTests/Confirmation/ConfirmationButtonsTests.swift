//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import Platform
import Testing

struct ConfirmationButtonsTests {
  @Test(arguments: [
    (["Use “Helium”", "Keep “Safari”"], 0),
    (["Keep “Safari”", "Use “Helium”"], 1),
    (["„Safari“ behalten", "„Helium“ verwenden"], 1),
  ])
  func `finds the button for the new browser in any order and language`(titles: [String], index: Int) {
    #expect(ConfirmationButtons(newName: "Helium", currentName: "Safari").indexOfNew(in: titles) == index)
  }

  @Test
  func `tells apart browsers whose names overlap`() {
    let toShort = ["Use “Firefox”", "Keep “Firefox Nightly”"]
    let toLong = ["Use “Firefox Nightly”", "Keep “Firefox”"]

    #expect(ConfirmationButtons(newName: "Firefox", currentName: "Firefox Nightly").indexOfNew(in: toShort) == 0)
    #expect(ConfirmationButtons(newName: "Firefox Nightly", currentName: "Firefox").indexOfNew(in: toLong) == 0)
  }

  @Test(arguments: [
    ["Open", "Cancel"],
    ["Open “Helium”", "Cancel"],
    ["Move “Helium” to Trash", "Done", "Cancel"],
    [],
  ])
  func `leaves every other dialog alone`(titles: [String]) {
    #expect(ConfirmationButtons(newName: "Helium", currentName: "Safari").indexOfNew(in: titles) == nil)
  }
}
