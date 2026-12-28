//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The panel that opens from the menu bar. Everything else the app shows is in a card below it.
public struct BrowserPanel: View {
  static let width: CGFloat = 310
  static let padding: CGFloat = 14

  private let viewModel: ViewModel

  public init(viewModel: ViewModel) {
    self.viewModel = viewModel
  }

  public var body: some View {
    VStack(spacing: 12) {
      BrowserCollection(items: viewModel.items)
        .simultaneousGesture(TapGesture().onEnded(viewModel.panelClicked))
      Divider()

      VStack(spacing: 0) {
        PanelFooter(viewModel: viewModel)

        #if DEBUG
          NameAnimationBar(animator: viewModel.nameAnimator)
        #endif
      }
    }
    .padding(Self.padding)
    .frame(width: Self.width)
    .contentShape(.rect)
    .onTapGesture(perform: viewModel.panelClicked)
    .onWindowVisibilityChange(perform: viewModel.panelChanged)
    .onChange(of: viewModel.defaultBrowser, viewModel.defaultBrowserChanged)
    .attachedCard(isPresented: viewModel.card != nil, staysOpen: viewModel.cards.staysOpen) {
      CardContent(card: viewModel.card, viewModel: viewModel)
    }
  }
}
