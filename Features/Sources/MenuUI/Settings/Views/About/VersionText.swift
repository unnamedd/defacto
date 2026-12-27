//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The version with its build, on one line. Without the build if there is no room for both.
struct VersionText: View {
  let version: String
  let build: String

  var body: some View {
    ViewThatFits(in: .horizontal) {
      Text("Version \(version) (\(build))")
      Text("Version \(version)")
    }
    .font(.callout)
    .foregroundStyle(.secondary)
    .lineLimit(1)
  }
}
