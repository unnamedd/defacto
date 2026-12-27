import Core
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
