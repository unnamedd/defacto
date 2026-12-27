//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Testing

@MainActor
struct SoftwareUpdateTests {
  private let update = SoftwareUpdate()

  @Test
  func `an answer is passed on only once`() {
    var answers = 0
    update.show(.available(version: "2.0")) { answers += 1 }

    update.acceptStep()
    update.acceptStep()

    #expect(answers == 1)
  }

  @Test
  func `declining hides the update`() {
    var isDeclined = false
    update.show(.available(version: "2.0"), accept: {}, decline: { isDeclined = true })

    update.declineStep()

    #expect(isDeclined)
    #expect(update.phase == .idle)
  }
}
