import Core

extension [Browser] {
  /// Keeps the first copy of each browser. The system lists its preferred copy first.
  func uniqueByIdentifier() -> [Browser] {
    var seen: Set<String> = []
    return filter { seen.insert($0.identifier).inserted }
  }
}
