//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct AboutLinks: View {
  let info: AboutInfo

  var body: some View {
    HStack(spacing: 4) {
      WebLink(title: "Source Code", destination: info.repositoryURL)
      WebLink(title: "Send Feedback", destination: info.feedbackURL)
      WebLink(title: "License", destination: info.licenseURL)
    }
    .font(.callout)
    .padding(.leading, -AccentLinkStyle.inset)
    .padding(.vertical, -4)
  }
}
