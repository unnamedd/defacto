//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Observation

public extension BrowserPanel {
  /// Decides what the panel and the card below it show.
  @MainActor
  @Observable
  final class ViewModel {

    // MARK: - Properties

    let info: AboutInfo
    let models: PanelModels
    let cards = PanelCards()
    let nameAnimator = NameAnimator()

    // MARK: - Private Properties

    private let actions: PanelActions

    // MARK: - Computed Properties

    var items: [BrowserItem] {
      models.switcher.browsers.map { BrowserItem($0, switcher: models.switcher, icons: models.icons) }
    }

    var defaultBrowser: Browser? {
      models.switcher.defaultBrowser
    }

    /// A card the user opened comes first. An update waits behind it.
    var card: PanelCard? {
      cards.opened ?? (models.update.isVisible ? .update : nil)
    }

    var tips: TipsCard.ViewModel {
      TipsCard.ViewModel(
        cards: cards,
        confirmation: models.confirmation,
        launchAtLogin: models.launchAtLogin,
        openFocusSettings: actions.openFocusSettings,
      )
    }

    // MARK: - Initializer

    public init(info: AboutInfo, models: PanelModels, actions: PanelActions) {
      self.info = info
      self.models = models
      self.actions = actions
    }

    // MARK: - Methods

    /// Opens or closes a card.
    func toggle(_ card: PanelCard) {
      models.update.leave()
      cards.toggle(card)
    }

    /// Checks for updates, or shows the update that is already going on. Another click puts a result away.
    func toggleUpdate() {
      if card == .update {
        models.update.leave()
        return
      }

      cards.close()

      if models.update.phase == .idle {
        checkForUpdates()
      }
      else {
        models.update.follow()
      }
    }

    func checkForUpdates() {
      models.update.follow()
      actions.checkForUpdates()
    }

    func panelChanged(isVisible: Bool) {
      if isVisible {
        cards.keep()
        nameAnimator.panelOpened()
      }
      else {
        models.update.leave()
        cards.closeLater()
        nameAnimator.panelClosed()
      }
    }

    func defaultBrowserChanged() {
      if let name = defaultBrowser?.name {
        nameAnimator.browserChanged(to: name)
      }
    }

    /// Quits right away if the user chose not to be asked.
    func requestQuit() {
      if models.quitConfirmation.isNeeded {
        toggle(.quit)
      }
      else {
        quit()
      }
    }

    func quit() {
      actions.quit()
    }
  }
}
