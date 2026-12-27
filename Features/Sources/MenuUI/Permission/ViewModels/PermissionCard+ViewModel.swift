//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
import Observation

extension PermissionCard {
  /// Leads the user through the permission, and notices when it is given.
  @MainActor
  @Observable
  final class ViewModel {

    // MARK: - Properties

    private(set) var scope = PermissionScope.preferred
    let cards: PanelCards

    // MARK: - Private Properties

    private let confirmation: AutomaticConfirmation

    // MARK: - Computed Properties

    var isAllowed: Bool {
      confirmation.isAllowed
    }

    // MARK: - Initializer

    init(confirmation: AutomaticConfirmation, cards: PanelCards) {
      self.confirmation = confirmation
      self.cards = cards
    }

    // MARK: - Methods

    func watchPermission() async {
      while Task.isCancelled == false {
        confirmation.refresh()
        try? await Task.sleep(for: .seconds(1))
      }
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
