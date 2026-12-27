//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct PanelHeader: View {
  let appName: String
  let browserName: String?
  @Binding var layout: BrowserLayout

  var body: some View {
    HStack {
      VStack(alignment: .leading, spacing: 1) {
        Text(appName)
          .font(.headline)
          .accessibilityAddTraits(.isHeader)
        Text(subtitle)
          .font(.callout)
          .foregroundStyle(.secondary)
          .lineLimit(1)
      }

      Spacer()
      LayoutPicker(layout: $layout)
    }
  }

  private var subtitle: LocalizedStringKey {
    browserName.map { "Default browser: \($0)" } ?? "Choose your default browser"
  }
}
