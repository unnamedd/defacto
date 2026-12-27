//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Switches the default browser when a Focus starts or ends.
@MainActor
public final class FocusSwitcher {

  // MARK: - Private Properties

  private let switcher: BrowserSwitcher
  private let store: any FocusRuleStore

  // MARK: - Initializer

  public init(switcher: BrowserSwitcher, store: any FocusRuleStore) {
    self.switcher = switcher
    self.store = store
  }

  // MARK: - Methods

  /// Pass `nil` when no Focus with a rule is active.
  ///
  /// The system sends no browsers when a Focus ends, so the browser to return to comes from the remembered rule.
  /// A repeated rule is ignored, which keeps a browser the user picked by hand during the Focus.
  public func apply(_ rule: FocusRule?) async {
    let previousRule = store.activeRule

    guard rule != previousRule
    else {
      return
    }

    store.activeRule = rule

    if let identifier = rule?.duringIdentifier ?? previousRule?.outsideIdentifier {
      await switcher.switchDefault(toBrowserWith: identifier)
    }
  }
}
