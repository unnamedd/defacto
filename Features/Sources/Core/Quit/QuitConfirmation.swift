import Observation

/// Holds whether the app asks before it quits.
@MainActor
@Observable
public final class QuitConfirmation {
  public var isNeeded: Bool {
    didSet {
      store.isQuitConfirmationNeeded = isNeeded
    }
  }

  private let store: any QuitConfirmationStore

  public init(store: any QuitConfirmationStore) {
    self.store = store
    isNeeded = store.isQuitConfirmationNeeded
  }
}
