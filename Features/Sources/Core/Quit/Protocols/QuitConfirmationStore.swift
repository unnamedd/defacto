//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers whether the app asks before it quits.
@MainActor
public protocol QuitConfirmationStore: AnyObject {
  var isQuitConfirmationNeeded: Bool { get set }
}
