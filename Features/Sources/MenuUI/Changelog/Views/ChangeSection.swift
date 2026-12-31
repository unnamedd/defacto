//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import SwiftUI

struct ChangeSection: View {
  let section: Changelog.Section

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      if section.title.isEmpty == false {
        Label(LocalizedStringKey(section.title), symbol: symbol)
          .font(.callout.bold())
          .foregroundStyle(Color.accentColor)
      }

      ForEach(section.changes, id: \.self) { change in
        ChangeRow(markdown: change)
      }
    }
  }

  private var symbol: Symbol {
    switch section.title {
    case "Fixed": .tools
    case "Improved": .wand
    default: .sparkles
    }
  }
}
