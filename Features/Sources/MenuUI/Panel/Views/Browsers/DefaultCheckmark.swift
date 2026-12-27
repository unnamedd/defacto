import SwiftUI

struct DefaultCheckmark: View {
  var body: some View {
    Image(symbol: .check)
      .symbolRenderingMode(.palette)
      .foregroundStyle(.white, Color.accentColor)
      .accessibilityHidden(true)
  }
}
