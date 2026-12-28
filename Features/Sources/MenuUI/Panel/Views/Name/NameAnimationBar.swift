//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

#if DEBUG
  import AppKit
  import SwiftUI

  // MARK: - NameAnimationBar

  /// Goes through the animations of the name, while the user holds Option. Only Defacto Debug has it, so its texts are
  /// not translated.
  struct NameAnimationBar: View {
    @State private var index = 0
    @State private var isOptionPressed = false

    let animator: NameAnimator

    private var animations: [NameAnimation] {
      NameAnimation.allCases
    }

    var body: some View {
      VStack(spacing: 0) {
        if isOptionPressed {
          controls
            .padding(.top, 12)
            .transition(.opacity)
        }
      }
      .frame(maxWidth: .infinity)
      .animation(.resize, value: isOptionPressed)
      .smoothHeight()
      .clipped()
      .onModifierKeysChanged(mask: .option) { _, keys in isOptionPressed = keys.contains(.option) }
      .onWindowVisibilityChange { _ in isOptionPressed = NSEvent.modifierFlags.contains(.option) }
    }
  }

  // MARK: - Private Methods

  private extension NameAnimationBar {
    var controls: some View {
      HStack(spacing: 6) {
        Group {
          Button("Again" as String) { show(index) }
          Button("Next" as String) { show((index + 1) % animations.count) }
        }
        .foregroundStyle(Color.accentColor)

        Spacer()
        Text(verbatim: "\(animations[index]) · \(index + 1) of \(animations.count)")
          .foregroundStyle(.secondary)
      }
      .font(.caption)
      .buttonStyle(.plain)
    }

    func show(_ index: Int) {
      self.index = index
      animator.start(animations[index])
    }
  }
#endif
