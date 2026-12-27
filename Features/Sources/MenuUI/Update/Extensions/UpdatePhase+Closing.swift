import Core

extension UpdatePhase {
  /// Once the download is done, the update can’t be stopped anymore.
  var isClosable: Bool {
    switch self {
    case .installing,
         .preparing: false
    case .available,
         .checking,
         .downloading,
         .failed,
         .idle,
         .upToDate: true
    }
  }
}
