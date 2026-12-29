//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The panel that opens from the menu bar. Everything else the app shows is in a card below it.
public struct BrowserPanel: View {
  static let width: CGFloat = 310
  static let padding: CGFloat = 14

  @Environment(\.dismiss) private var dismiss

  private let viewModel: ViewModel
  private let close: (() -> Void)?

  public init(viewModel: ViewModel) {
    self.init(viewModel: viewModel, close: nil)
  }

  /// Without `close`, the menu bar closes the panel.
  init(viewModel: ViewModel, close: (() -> Void)?) {
    self.viewModel = viewModel
    self.close = close
  }

  public var body: some View {
    VStack(spacing: 12) {
      BrowserCollection(items: viewModel.items)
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
    .background {
      PanelKey(title: "Quit", shortcut: .defaultAction, isActive: viewModel.card == .quit, action: viewModel.quit)
      // Without a card to close, Escape closes the panel.
      PanelKey(title: "Close", shortcut: .cancelAction, isActive: viewModel.canCloseCard, action: viewModel.closeCard)
    }
    .onTapGesture(perform: viewModel.panelClicked)
    .modifier(OptionKeyReader())
    .onWindowVisibilityChange(perform: viewModel.panelChanged)
    .onChange(of: viewModel.defaultBrowser, viewModel.defaultBrowserChanged)
    .onChange(of: viewModel.models.menuBarPresence.isWanted) { _, isWanted in
      if isWanted == false {
        close?() ?? dismiss()
      }
    }
    .attachedCard(isPresented: viewModel.card != nil, staysOpen: viewModel.cards.staysOpen) {
      CardContent(card: viewModel.card, viewModel: viewModel)
    }
  }
}
