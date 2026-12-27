/// Remembers whether the app asks before it quits.
@MainActor
public protocol QuitConfirmationStore: AnyObject {
  var isQuitConfirmationNeeded: Bool { get set }
}
