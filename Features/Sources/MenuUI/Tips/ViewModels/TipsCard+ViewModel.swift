//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core

extension TipsCard {
  /// Knows which tips the user already follows, and takes them to the right place for the others.
  @MainActor
  struct ViewModel {

    // MARK: - Properties

    let cards: PanelCards

    // MARK: - Private Properties

    private let confirmation: AutomaticConfirmation
    private let launchAtLogin: LaunchAtLogin
    private let openFocusSettings: () -> Void

    // MARK: - Initializer

    init(
      cards: PanelCards,
      confirmation: AutomaticConfirmation,
      launchAtLogin: LaunchAtLogin,
      openFocusSettings: @escaping () -> Void,
    ) {
      self.cards = cards
      self.confirmation = confirmation
      self.launchAtLogin = launchAtLogin
      self.openFocusSettings = openFocusSettings
    }

    // MARK: - Methods

    func status(of tip: Tip) -> TipStatus {
      switch tip {
      case .confirmation: confirmation.isAllowed ? .done : .action("Set Up…", .sliders)
      case .focus: .action("Open Focus Settings", .openElsewhere)
      case .icon: .action("Choose Icon", .brush)
      case .letter,
           .menu: .nothingToDo
      case .login: launchAtLogin.isEnabled ? .done : .action("Turn On", .power)
      }
    }

    func follow(_ tip: Tip) {
      switch tip {
      case .confirmation:
        cards.push(.permission)

      case .focus:
        cards.push(.focusGuide)
        showFocusSettings()

      case .icon:
        cards.push(.settings)

      case .letter,
           .menu:
        break

      case .login:
        launchAtLogin.toggle()
      }
    }

    /// The steps stay on screen while the user follows them. Nothing tells the app when they are done.
    func showFocusSettings() {
      cards.keepOpen()
      openFocusSettings()
    }
  }
}
