//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

/// A web browser installed on this Mac.
public struct Browser: Hashable, Identifiable, Sendable {
  public let id: String
  public let name: String
  public let applicationURL: URL

  public init(identifier: String, name: String, applicationURL: URL) {
    id = identifier
    self.name = name
    self.applicationURL = applicationURL
  }
}
