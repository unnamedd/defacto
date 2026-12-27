//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Opens a page in the default browser.
struct WebLink: View {
  @Environment(\.openURL) private var openURL

  let title: LocalizedStringKey
  let destination: URL

  var body: some View {
    Button(title) { openURL(destination) }
      .buttonStyle(LinkButtonStyle())
      .pointerStyle(.link)
      .accessibilityRemoveTraits(.isButton)
      .accessibilityAddTraits(.isLink)
  }
}
