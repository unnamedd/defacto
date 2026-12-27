//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
@testable import MenuUI
import Testing

struct UpdateActionTests {
  @Test(arguments: [
    (UpdatePhase.available(version: "2.0"), UpdateAction.install),
    (.downloading(progress: 0.4), .cancel),
    (.failed(message: "No connection"), .retry),
  ])
  func `a step the user can act on has one action`(phase: UpdatePhase, action: UpdateAction) {
    #expect(UpdateAction(phase: phase) == action)
    #expect(phase.isClosable)
  }

  @Test(arguments: [UpdatePhase.checking, .upToDate])
  func `a step without an action can be closed`(phase: UpdatePhase) {
    #expect(UpdateAction(phase: phase) == nil)
    #expect(phase.isClosable)
  }

  @Test(arguments: [UpdatePhase.preparing, .installing])
  func `an update that can’t be stopped has no way to close it`(phase: UpdatePhase) {
    #expect(UpdateAction(phase: phase) == nil)
    #expect(phase.isClosable == false)
  }
}
