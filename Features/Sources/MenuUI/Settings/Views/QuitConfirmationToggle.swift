import Core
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
