//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar
import SwiftUI

// MARK: - BrowserPanelFooter

struct BrowserPanelFooter: View {
  @AppStorage("hasSeenTips") private var hasSeenTips = false

  let viewModel: BrowserPanel.ViewModel

  var body: some View {
    PanelFooter(
      leading: [.settings, .tips, .update],
      trailing: [.quit],
      appName: viewModel.info.name,
      nameAnimator: viewModel.nameAnimator,
      selectedItem: selectedItem,
      news: hasSeenTips ? [] : [.tips],
      perform: perform,
    )
  }
}

// MARK: - Private Methods

private extension BrowserPanelFooter {
  var selectedItem: FooterItem? {
    switch viewModel.card {
    case .quit: .quit
    case .settings: .settings
    case .tips: .tips
    case .update: .update
    case .changelog,
         .focusGuide,
         .hideIcon,
         nil,
         .permission: nil
    }
  }

  func perform(_ item: FooterItem) {
    switch item {
    case .quit:
      viewModel.requestQuit()

    case .settings:
      viewModel.toggle(.settings)

    case .tips:
      hasSeenTips = true
      viewModel.toggle(.tips)

    case .update:
      viewModel.toggleUpdate()
    }
  }
}
