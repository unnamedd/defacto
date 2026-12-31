//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

struct AboutSection: View {
  let info: AboutInfo
  let style: IconStyle
  let showChangelog: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack(spacing: 10) {
        style.artwork
          .resizable()
          .frame(width: 40, height: 40)
          .accessibilityHidden(true)

        VStack(alignment: .leading, spacing: 1) {
          Text(info.name)
            .font(.headline)
          VersionText(version: info.version, build: info.build)
        }
        .frame(maxWidth: .infinity, alignment: .leading)

        ActionButton(title: "What’s New", symbol: .sparkles, action: showChangelog)
          .controlSize(.small)
      }

      AboutLinks(info: info)

      Text(info.copyright)
        .font(.caption)
        .foregroundStyle(.secondary)
    }
  }
}
