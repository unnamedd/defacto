//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers the browsers the user hid from the list.
@MainActor
public protocol HiddenBrowsersStore: AnyObject {
  var hiddenIdentifiers: Set<String> { get set }
}
