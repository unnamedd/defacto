//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - NoticeBubble

/// What a notice looks like: a capsule like the one macOS shows for a Focus or AirPods.
///
/// Its window never has the focus, so it is told to look active, like a card.
struct NoticeBubble: View {
  /// The empty room around the capsule, for its shadow and the close button on its edge.
  static let room: CGFloat = 28

  /// How far the close button reaches over the edge.
  private static let overhang: CGFloat = 5
  private static let longestText: CGFloat = 220

  @State private var isHovered = false

  private let notice: Notice
  private let actions: NoticeActions

  init(notice: Notice, actions: NoticeActions) {
    self.notice = notice
    self.actions = actions
  }

  var body: some View {
    content
      .background {
        Capsule()
          .fill(.regularMaterial)
          .shadow(color: .black.opacity(0.28), radius: 9, y: 4)
      }
      .overlay {
        Capsule().strokeBorder(.primary.opacity(0.1), lineWidth: 1)
      }
      .contentShape(.capsule)
      .onTapGesture(perform: actions.click)
      .accessibilityElement(children: .combine)
      .accessibilityAddTraits(.isButton)
      .gesture(drag)
      .overlay(alignment: .topLeading) {
        NoticeCloseButton(close: actions.close)
          .opacity(isHovered ? 1 : 0)
          .offset(x: -Self.overhang + 2, y: -Self.overhang)
      }
      .padding(Self.overhang)
      .fixedSize()
      .contentShape(.rect)
      .onHover(perform: hoverChanged)
      .padding(Self.room - Self.overhang)
      .animation(.easeOut(duration: 0.15), value: isHovered)
      .environment(\.appearsActive, true)
      .focusEffectDisabled()
  }
}

// MARK: - Private Views

private extension NoticeBubble {
  var content: some View {
    HStack(spacing: 11) {
      NoticeImage(picture: notice.picture)

      WidthLimit(width: Self.longestText) {
        NoticeText(notice: notice)
      }
    }
    .padding(.leading, 14)
    // A little more, because the text comes closer to the round end than the picture.
    .padding(.trailing, 22)
    .padding(.vertical, 8)
  }

  /// The window moves along, so the gesture only tells that something happened, and not where.
  var drag: some Gesture {
    DragGesture(minimumDistance: 3)
      .onChanged { _ in actions.drag() }
      .onEnded { _ in actions.drop() }
  }

  func hoverChanged(isHovered: Bool) {
    self.isHovered = isHovered
    actions.hover(isHovered)
  }
}
