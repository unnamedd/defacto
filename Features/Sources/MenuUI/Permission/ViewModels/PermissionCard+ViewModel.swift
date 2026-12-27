//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
import Observation

// MARK: - PermissionCard.ViewModel

extension PermissionCard {
  /// Leads the user through the permission, and closes the card once it is given.
  @MainActor
  @Observable
  final class ViewModel {

    // MARK: - Properties

    private(set) var scope = PermissionScope.preferred
    let cards: PanelCards

    // MARK: - Private Properties

    private let confirmation: AutomaticConfirmation
    private let readingTime: Duration

    // MARK: - Computed Properties

    var isAllowed: Bool {
      confirmation.isAllowed
    }

    // MARK: - Initializer

    init(confirmation: AutomaticConfirmation, cards: PanelCards, readingTime: Duration = .reading) {
      self.confirmation = confirmation
      self.cards = cards
      self.readingTime = readingTime
    }

    // MARK: - Methods

    func watchPermission() async {
      confirmation.refresh()

      while isAllowed == false {
        guard await (try? Task.sleep(for: .seconds(1))) != nil
        else {
          return
        }

        confirmation.refresh()
      }

      await closeWhenRead()
    }

    func switchScope() {
      scope = scope.other
    }

    func copyPath() {
      NSPasteboard.general.clearContents()
      NSPasteboard.general.setString(confirmation.dialogOwnerPath, forType: .string)
    }

    /// Asking adds the app to the list that the steps mention.
    func openSettings() {
      cards.keepOpen()
      confirmation.request()
      confirmation.openSettings()
    }
  }
}

// MARK: - Private Methods

private extension PermissionCard.ViewModel {
  func closeWhenRead() async {
    if await (try? Task.sleep(for: readingTime)) != nil, cards.opened == .permission {
      cards.close()
    }
  }
}
