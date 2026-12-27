//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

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
