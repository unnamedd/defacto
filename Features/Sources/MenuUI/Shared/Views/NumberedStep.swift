import SwiftUI

struct NumberedStep: View {
  let number: Int
  let text: LocalizedStringKey

  var body: some View {
    HStack(alignment: .firstTextBaseline, spacing: 10) {
      Text(number, format: .number)
        .font(.callout.bold())
        .foregroundStyle(.white)
        .frame(width: 22, height: 22)
        .background(Color.accentColor, in: .circle)

      Text(text)
        .fixedSize(horizontal: false, vertical: true)
    }
    .accessibilityElement(children: .combine)
  }
}
