//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

extension Duration {
  /// How long a result stays before its card closes by itself.
  static let reading = Duration.seconds(4)

  /// How long the panel remembers an open card after it closes.
  static let cardMemory = Duration.seconds(30)
}
