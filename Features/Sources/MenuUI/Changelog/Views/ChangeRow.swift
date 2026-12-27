//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct ChangeRow: View {
  let markdown: String

  var body: some View {
    HStack(alignment: .firstTextBaseline, spacing: 8) {
      Text(verbatim: "•")
        .foregroundStyle(.secondary)
        .accessibilityHidden(true)
      Text(text)
        .fixedSize(horizontal: false, vertical: true)
    }
    .font(.callout)
  }

  private var text: AttributedString {
    (try? AttributedString(markdown: markdown)) ?? AttributedString(markdown)
  }
}
