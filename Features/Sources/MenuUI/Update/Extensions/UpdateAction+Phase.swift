import Core

extension UpdateAction {
  init?(phase: UpdatePhase) {
    switch phase {
    case .available: self = .install
    case .downloading: self = .cancel
    case .failed: self = .retry
    case .checking,
         .idle,
         .installing,
         .preparing,
         .upToDate: return nil
    }
  }
}
