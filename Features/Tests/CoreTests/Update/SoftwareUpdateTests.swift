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

  @Test
  func `being up to date goes away by itself`() async {
    update.follow()
    update.show(.upToDate)
    #expect(update.isVisible)

    await update.leaveWhenUpToDate(after: .milliseconds(10))
    #expect(update.phase == .idle)
  }

  @Test(arguments: [UpdatePhase.available(version: "2.0"), .checking, .failed(message: "No connection")])
  func `every other step waits for the user`(phase: UpdatePhase) async {
    update.follow()
    update.show(phase)

    await update.leaveWhenUpToDate(after: .milliseconds(10))
    #expect(update.phase == phase)
  }

  @Test
  func `another check keeps the card`() async {
    update.follow()
    update.show(.upToDate)
    let leaving = Task { await update.leaveWhenUpToDate(after: .milliseconds(50)) }
    await Task.yield()

    update.show(.checking)
    await leaving.value
    #expect(update.phase == .checking)
  }
}
