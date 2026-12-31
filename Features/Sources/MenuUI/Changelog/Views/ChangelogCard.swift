//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import MenuBar
import SwiftUI

struct ChangelogCard: View {
  let changelog: Changelog
  let cards: PanelCards

  var body: some View {
    Card(title: "What’s New", cards: cards) {
      CardScrollView(height: 340) {
        ForEach(changelog.releases, id: \.title) { release in
          ReleaseView(release: release)
        }
      }
    }
  }
}
