//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

// MARK: - MenuBarToggle

/// Turning it off asks first, so the switch only moves once the icon is hidden.
struct MenuBarToggle: View {
  let presence: MenuBarPresence
  let askToHide: () -> Void

  var body: some View {
    SettingsRow(title: "Show in Menu Bar") {
      Toggle("Show in Menu Bar", isOn: Binding(get: { presence.isWanted }, set: change))
        .toggleStyle(AccentSwitchStyle())
    }
  }
}

// MARK: - Private Methods

private extension MenuBarToggle {
  func change(isWanted: Bool) {
    if isWanted {
      presence.show()
    }
    else {
      askToHide()
    }
  }
}
