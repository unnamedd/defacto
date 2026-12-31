//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct PermissionGranted: View {
  var body: some View {
    Label {
      Text("You’re all set. Pick a browser to try it.")
    } icon: {
      Image(symbol: .seal)
        .foregroundStyle(.green)
    }
  }
}
