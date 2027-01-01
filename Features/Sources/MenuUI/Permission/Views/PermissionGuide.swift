//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

struct PermissionGuide: View {
  let viewModel: PermissionCard.ViewModel

  var body: some View {
    NumberedSteps(steps: viewModel.scope.steps)

    // Says plainly what the permission allows.
    NoteBox(text: viewModel.scope.explanation, symbol: .hand)

    if #available(macOS 27.3, *) {
      Button(viewModel.scope.switchTitle, action: viewModel.switchScope)
        .buttonStyle(AccentLinkStyle())
        .padding(.leading, -AccentLinkStyle.inset)
        .padding(.vertical, -4)
    }

    HStack {
      if viewModel.scope == .dialogOnly {
        ActionButton(title: "Copy Path", symbol: .copy, action: viewModel.copyPath)
      }

      Spacer()
      ActionButton(
        title: "Open Settings",
        symbol: .openElsewhere,
        tint: .accentColor,
        action: viewModel.openSettings,
      )
    }
  }
}
