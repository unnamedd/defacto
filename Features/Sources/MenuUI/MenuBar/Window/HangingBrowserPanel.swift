//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuBar

/// Opens the panel for someone who hid the icon. The icon is only in the menu bar while the panel is open.
@MainActor
public final class HangingBrowserPanel {
  private let presenter: HangingPanelPresenter<BrowserPanel>

  public init(viewModel: BrowserPanel.ViewModel) {
    presenter = HangingPanelPresenter(willOpen: viewModel.panelWillOpen) { close in
      BrowserPanel(viewModel: viewModel, close: close)
    }
  }

  public func open() {
    presenter.open()
  }
}
