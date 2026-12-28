//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

#if DEBUG
  import SwiftUI

  // MARK: - NameAnimationBar

  /// Goes through the animations of the name. Only Defacto Debug has it, so its texts are not translated.
  struct NameAnimationBar: View {
    @State private var index = 0

    let animator: NameAnimator

    private var animations: [NameAnimation] {
      NameAnimation.allCases
    }

    var body: some View {
      HStack(spacing: 6) {
        Button("Again" as String) { show(index) }
        Button("Next" as String) { show((index + 1) % animations.count) }
        Spacer()
        Text(verbatim: "\(animations[index]) · \(index + 1) of \(animations.count)")
          .foregroundStyle(.secondary)
      }
      .font(.caption)
      .buttonStyle(.link)
    }
  }

  // MARK: - Private Methods

  private extension NameAnimationBar {
    func show(_ index: Int) {
      self.index = index
      animator.start(animations[index])
    }
  }
#endif
