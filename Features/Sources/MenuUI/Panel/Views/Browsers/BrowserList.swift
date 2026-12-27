//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct BrowserList: View {
  let items: [BrowserItem]

  var body: some View {
    VStack(spacing: 2) {
      ForEach(items) { item in
        BrowserRow(item: item)
      }
    }
  }
}
