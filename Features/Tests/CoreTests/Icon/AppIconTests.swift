//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Testing

@MainActor
struct AppIconTests {
  @Test
  func `remembers and applies the chosen icon`() {
    let mock = AppIconMock()

    AppIcon(store: mock, changer: mock).choose(.crown)
    #expect(mock.style == .crown)

    AppIcon(store: mock, changer: mock).restore()
    #expect(mock.applied == [.crown])
    #expect(mock.restored == [.crown])
  }
}
