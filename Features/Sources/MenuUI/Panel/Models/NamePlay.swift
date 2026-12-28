//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// One time that the name moves.
struct NamePlay: Equatable {
  let animation: NameAnimation

  /// Tells two equal animations in a row apart.
  let number: Int
}
