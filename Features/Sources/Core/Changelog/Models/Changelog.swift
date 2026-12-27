/// What changed in each version, newest first.
public struct Changelog: Equatable, Sendable {
  public let releases: [Release]

  public init(releases: [Release]) {
    self.releases = releases
  }
}
