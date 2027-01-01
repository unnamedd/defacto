//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// The pages about the app. `AboutSection` puts them in a row.
struct AboutLinks: View {
  let info: AboutInfo

  var body: some View {
    WebLink(title: "Source Code", destination: info.repositoryURL)
    WebLink(title: "Send Feedback", destination: info.feedbackURL)
    WebLink(title: "License", destination: info.licenseURL)
  }
}
