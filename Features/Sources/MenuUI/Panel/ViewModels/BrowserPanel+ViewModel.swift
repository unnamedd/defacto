//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import MenuBar
import Observation
import UpdateFlow

public extension BrowserPanel {
  /// Decides what the panel and the card below it show.
  @MainActor
  @Observable
  final class ViewModel {

    // MARK: - Properties

    let info: AboutInfo
    let models: PanelModels
    let cards = PanelCards()
    let nameAnimator = NameAnimator(animations: NameAnimation.allCases, calmest: .breathe)

    // MARK: - Private Properties

    private let actions: PanelActions

    // MARK: - Computed Properties

    /// A hidden browser is there while it is the default one, so that the panel always shows where links open.
    var items: [BrowserItem] {
      models.switcher.browsers
        .filter { models.hiddenBrowsers.contains($0) == false || models.switcher.isDefault($0) }
        .map { BrowserItem($0, models: models, selected: panelClicked) }
    }

    var hiddenItems: [HiddenBrowserItem] {
      models.switcher.browsers
        .filter(models.hiddenBrowsers.contains)
        .map { HiddenBrowserItem($0, models: models) }
    }

    var defaultBrowser: Browser? {
      models.switcher.defaultBrowser
    }

    /// A card the user opened comes first. An update waits behind it.
    var card: PanelCard? {
      cards.opened ?? (models.update.isVisible ? .update : nil)
    }

    /// Whether Escape closes the card first, and not the whole panel.
    var canCloseCard: Bool {
      switch card {
      case nil: false
      case .update: models.update.phase.closesWithEscape
      default: true
      }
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

    /// A click next to the card puts it away. An update that is not over still waits for the user.
    func panelClicked() {
      models.update.leave()
      cards.closeUnlessStaying()
    }

    /// Closes only the card on top. An update can wait behind it.
    func closeCard() {
      if card == .update {
        models.update.declineStep()
      }
      else {
        cards.close()
      }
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

    /// The panel closes, and takes the icon with it.
    func hideIcon() {
      cards.close()
      models.menuBarPresence.hide()
    }

    /// The icon has to be in the menu bar before the panel can hang from it.
    func panelWillOpen() {
      models.menuBarPresence.isPanelOpen = true
    }

    func panelChanged(isVisible: Bool) {
      models.menuBarPresence.isPanelOpen = isVisible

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
        nameAnimator.show(name)
      }
    }

    /// Quits right away if the user chose not to be asked. While the question is open, it only closes it: the user may
    /// just have changed that choice there.
    func requestQuit() {
      if models.quitConfirmation.isNeeded || card == .quit {
        toggle(.quit)
      }
      else {
        quit()
      }
    }

    /// Asks first, and takes a second press as the answer. Holding the keys down is not a second press.
    func quitShortcutPressed(isRepeat: Bool) {
      if isRepeat {
        return
      }

      if card == .quit {
        quit()
      }
      else {
        requestQuit()
      }
    }

    func quit() {
      actions.quit()
    }
  }
}
