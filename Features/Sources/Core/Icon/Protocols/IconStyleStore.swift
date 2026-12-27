//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers the chosen icon.
@MainActor
public protocol IconStyleStore: AnyObject {
  var style: IconStyle { get set }
}
