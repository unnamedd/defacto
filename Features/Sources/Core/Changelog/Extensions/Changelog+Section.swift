public extension Changelog {
  /// Changes of one kind, such as everything that is new.
  struct Section: Equatable, Sendable {
    public let title: String
    public internal(set) var changes: [String]

    public init(title: String, changes: [String]) {
      self.title = title
      self.changes = changes
    }
  }
}
