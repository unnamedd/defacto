//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers the rule of the active Focus, also after the app quits.
@MainActor
public protocol FocusRuleStore: AnyObject {
  var activeRule: FocusRule? { get set }
}
