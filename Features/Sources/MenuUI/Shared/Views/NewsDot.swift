import SwiftUI

/// Marks something the user has not looked at yet.
struct NewsDot: View {
  var body: some View {
    Circle()
      .fill(Color.accentColor)
      .frame(width: 7, height: 7)
      .padding(4)
      .accessibilityLabel("New")
  }
}
