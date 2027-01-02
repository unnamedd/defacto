//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import DesignSystem
import SwiftUI

/// Brings hidden browsers back. Takes no space when there are none.
struct HiddenBrowserList: View {
  let items: [HiddenBrowserItem]

  var body: some View {
    if items.isEmpty == false {
      SettingsGroup(title: "Hidden Browsers") {
        ForEach(items, content: HiddenBrowserRow.init)
      }
      .transition(.dissolve)
    }
  }
}
