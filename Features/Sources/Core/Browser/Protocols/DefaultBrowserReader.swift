//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Tells which browser is currently the system default.
@MainActor
public protocol DefaultBrowserReader {
  func defaultBrowserIdentifier() -> String?
}
