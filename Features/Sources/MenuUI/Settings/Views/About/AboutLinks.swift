//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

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
    .padding(.leading, -LinkButtonStyle.inset)
    .padding(.vertical, -4)
  }
}
