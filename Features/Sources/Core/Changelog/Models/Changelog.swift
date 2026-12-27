//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// What changed in each version, newest first.
public struct Changelog: Equatable, Sendable {
  public let releases: [Release]

  public init(releases: [Release]) {
    self.releases = releases
  }
}
