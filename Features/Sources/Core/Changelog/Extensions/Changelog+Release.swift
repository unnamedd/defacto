public extension Changelog {
  struct Release: Equatable, Sendable {
    public let title: String
    public internal(set) var sections: [Section]

    public init(title: String, sections: [Section]) {
      self.title = title
      self.sections = sections
    }
  }
}
