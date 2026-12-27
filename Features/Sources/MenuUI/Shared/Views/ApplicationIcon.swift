import SwiftUI

struct ApplicationIcon: View {
  let image: CGImage?
  let side: CGFloat

  var body: some View {
    icon
      .resizable()
      .scaledToFit()
      .frame(width: side, height: side)
      .accessibilityHidden(true)
  }

  private var icon: Image {
    image.map { Image(decorative: $0, scale: 1) } ?? Image(symbol: .globe)
  }
}
