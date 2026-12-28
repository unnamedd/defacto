//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Holds the browsers the user doesn't want to see in the list.
///
/// A browser stays hidden when it is uninstalled, so that it doesn't come back with a new installation.
@MainActor
@Observable
public final class HiddenBrowsers {

  // MARK: - Private Properties

  private var identifiers: Set<String> {
    didSet {
      store.hiddenIdentifiers = identifiers
    }
  }

  private let store: any HiddenBrowsersStore

  // MARK: - Initializer

  public init(store: any HiddenBrowsersStore) {
    self.store = store
    identifiers = store.hiddenIdentifiers
  }

  // MARK: - Methods

  public func contains(_ browser: Browser) -> Bool {
    identifiers.contains(browser.id)
  }

  public func hide(_ browser: Browser) {
    identifiers.insert(browser.id)
  }

  public func show(_ browser: Browser) {
    identifiers.remove(browser.id)
  }
}
