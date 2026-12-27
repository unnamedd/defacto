import AppKit
import Core
import Observation

extension PermissionCard {
  /// Leads the user through the permission, and notices when it is given.
  @MainActor
  @Observable
  final class ViewModel {
    private(set) var scope = PermissionScope.preferred

    private let confirmation: AutomaticConfirmation
    let cards: PanelCards

    init(confirmation: AutomaticConfirmation, cards: PanelCards) {
      self.confirmation = confirmation
      self.cards = cards
    }

    var isAllowed: Bool {
      confirmation.isAllowed
    }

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
