//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Switches the default browser when a Focus starts or ends.
@MainActor
@Observable
public final class FocusSwitcher {

  // MARK: - Properties

  /// Runs when a Focus that started or ended really changed the default browser.
  @ObservationIgnored public var browserChanged: (Browser) -> Void = { _ in }

  // MARK: - Private Properties

  /// The rule of the Focus that is on now.
  private var activeRule: FocusRule? {
    didSet {
      store.activeRule = activeRule
    }
  }

  private let switcher: BrowserSwitcher
  private let store: any FocusRuleStore

  // MARK: - Computed Properties

  /// Whether the default browser changes again when the Focus that is on now ends.
  public var changesBack: Bool {
    activeRule?.outsideIdentifier != nil
  }

  // MARK: - Initializer

  public init(switcher: BrowserSwitcher, store: any FocusRuleStore) {
    self.switcher = switcher
    self.store = store
    activeRule = store.activeRule
  }

  // MARK: - Methods

  /// Whether the Focus that is on now asks for this browser, also after the user picked another one by hand.
  public func isChosen(_ browser: Browser) -> Bool {
    activeRule?.duringIdentifier == browser.id
  }

  /// Pass `nil` when no Focus with a rule is active.
  ///
  /// The system sends no browsers when a Focus ends, so the browser to return to comes from the remembered rule.
  /// A repeated rule is ignored, which keeps a browser the user picked by hand during the Focus.
  public func apply(_ rule: FocusRule?) async {
    let previousRule = activeRule

    guard rule != previousRule
    else {
      return
    }

    activeRule = rule

    if let identifier = rule?.duringIdentifier ?? previousRule?.outsideIdentifier,
       let browser = await switcher.switchDefault(toBrowserWith: identifier)
    {
      browserChanged(browser)
    }
  }
}
