//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppIntents
import Core

/// Offers the installed browsers in the Focus settings, without the ones the user hid.
public struct BrowserEntityQuery: EntityQuery {

  // MARK: - Private Properties

  @Dependency private var switcher: BrowserSwitcher
  @Dependency private var hiddenBrowsers: HiddenBrowsers

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  /// Also finds hidden browsers, so that a filter that already uses one keeps working.
  @MainActor
  public func entities(for identifiers: [String]) async throws -> [BrowserEntity] {
    switcher.browsers.filter { identifiers.contains($0.id) }.map { BrowserEntity($0) }
  }

  @MainActor
  public func suggestedEntities() async throws -> [BrowserEntity] {
    switcher.browsers.filter { hiddenBrowsers.contains($0) == false }.map { BrowserEntity($0) }
  }
}
