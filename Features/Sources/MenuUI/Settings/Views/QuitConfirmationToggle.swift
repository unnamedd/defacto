//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

struct QuitConfirmationToggle: View {
  @Bindable var confirmation: QuitConfirmation

  var body: some View {
    SettingsRow(title: "Ask Before Quitting") {
      Toggle("Ask Before Quitting", isOn: $confirmation.isNeeded)
        .toggleStyle(AccentSwitchStyle())
    }
  }
}
