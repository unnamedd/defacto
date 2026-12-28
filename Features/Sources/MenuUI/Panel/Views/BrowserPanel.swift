//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The panel that opens from the menu bar. Everything else the app shows is in a card below it.
public struct BrowserPanel: View {
  static let width: CGFloat = 310
  static let padding: CGFloat = 14

  @AppStorage(BrowserLayout.storageKey) private var layout = BrowserLayout.grid

  private let viewModel: ViewModel

  public init(viewModel: ViewModel) {
    self.viewModel = viewModel
  }

  public var body: some View {
    VStack(spacing: 12) {
      PanelHeader(appName: viewModel.info.name, browserName: viewModel.browserName, layout: $layout)
      BrowserCollection(items: viewModel.items, layout: layout)
      Divider()
      PanelFooter(viewModel: viewModel)
    }
    .padding(Self.padding)
    .frame(width: Self.width)
    .onWindowVisibilityChange(perform: viewModel.panelChanged)
    .attachedCard(isPresented: viewModel.card != nil, staysOpen: viewModel.cards.staysOpen) {
      CardContent(card: viewModel.card, viewModel: viewModel)
    }
  }
}
