import SwiftUI

/// What every card below the panel is made of: a header and content, as wide as the panel. `CardSurface` is behind it.
struct Card<Content: View>: View {
  let header: CardHeader
  @ViewBuilder let content: Content

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      header
      content
    }
    .padding(BrowserPanel.padding)
    .frame(width: BrowserPanel.width)
  }
}
