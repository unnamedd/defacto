//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

struct LaunchAtLoginToggle: View {
  let launchAtLogin: LaunchAtLogin

  var body: some View {
    SettingsRow(title: "Open at Login") {
      Toggle("Open at Login", isOn: Binding(get: { launchAtLogin.isEnabled }, set: { _ in launchAtLogin.toggle() }))
        .toggleStyle(AccentSwitchStyle())
    }
  }
}
