//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The name as a sign with two sides. It only ever turns on, so each text follows from the one before it.
struct NameSign: Equatable {

  // MARK: - Properties

  /// How many times the sign has turned. The even sides are the front, and the odd ones the back.
  private(set) var turns = 0

  /// The browser on each side, or nothing for the app's own name.
  private(set) var browsers: [String?] = [nil, nil]

  // MARK: - Computed Properties

  var shown: String? {
    browsers[turns % 2]
  }

  // MARK: - Methods

  mutating func turn(to browser: String?) {
    turns += 1
    replace(with: browser)
  }

  /// Changes the side that is on its way to the front, while nobody can see it yet.
  mutating func replace(with browser: String?) {
    browsers[turns % 2] = browser
  }
}
