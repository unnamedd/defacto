//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import DesignSystem
import SwiftUI

/// Shows whether switching works without the macOS confirmation, and leads to the guide if it doesn't.
struct ConfirmationRow: View {
  let confirmation: AutomaticConfirmation
  let setUp: () -> Void

  var body: some View {
    SettingsRow(title: "Switch Without Confirming", icon: SettingsIcon(symbol: .tap, color: .indigo)) {
      if confirmation.isAllowed {
        ActionButton(title: "On", symbol: .check, tint: .green, action: confirmation.openSettings)
          .help("Open System Settings")
      }
      else {
        ActionButton(title: "Set Up…", symbol: .sliders, action: setUp)
      }
    }
  }
}
