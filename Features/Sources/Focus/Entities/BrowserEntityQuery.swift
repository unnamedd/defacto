//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppIntents
import Core

/// Offers the installed browsers in the Focus settings.
public struct BrowserEntityQuery: EntityQuery {

  // MARK: - Private Properties

  @Dependency private var switcher: BrowserSwitcher

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  @MainActor
  public func entities(for identifiers: [String]) async throws -> [BrowserEntity] {
    try await suggestedEntities().filter { identifiers.contains($0.id) }
  }

  @MainActor
  public func suggestedEntities() async throws -> [BrowserEntity] {
    switcher.browsers.map { BrowserEntity($0) }
  }
}
