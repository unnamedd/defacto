//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The browsers chosen for one Focus.
public struct FocusRule: Codable, Equatable, Sendable {
  public let duringIdentifier: String
  public let outsideIdentifier: String?

  public init(duringIdentifier: String, outsideIdentifier: String?) {
    self.duringIdentifier = duringIdentifier
    self.outsideIdentifier = outsideIdentifier
  }
}
