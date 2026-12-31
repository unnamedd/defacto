//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// Says plainly what the permission allows.
struct PermissionNote: View {
  let text: LocalizedStringKey

  var body: some View {
    Label {
      Text(text)
        .fixedSize(horizontal: false, vertical: true)
    } icon: {
      Image(symbol: .hand)
        .foregroundStyle(Color.accentColor)
    }
    .foregroundStyle(.secondary)
    .padding(10)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(.quaternary.opacity(0.5), in: .rect(cornerRadius: 10))
  }
}
