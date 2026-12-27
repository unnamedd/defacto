//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct SettingsRow<Control: View>: View {
  let title: LocalizedStringKey
  @ViewBuilder let control: Control

  var body: some View {
    HStack {
      Text(title)
      Spacer()
      control
    }
    .controlSize(.small)
    .frame(minHeight: 22)
  }
}
