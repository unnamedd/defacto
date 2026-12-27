/// The steps of checking for and installing a new version.
public enum UpdatePhase: Equatable, Sendable {
  case idle
  case checking
  case upToDate
  case available(version: String)
  case downloading(progress: Double?)
  case preparing
  case installing
  case failed(message: String)
}
