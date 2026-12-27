import SwiftUI

struct LayoutPicker: View {
  @Binding var layout: BrowserLayout

  var body: some View {
    Picker("Layout", selection: $layout) {
      ForEach(BrowserLayout.allCases, id: \.self) { layout in
        Label(layout.title, symbol: layout.symbol)
          .labelStyle(.iconOnly)
          .help(layout.title)
      }
    }
    .pickerStyle(.segmented)
    .labelsHidden()
    .fixedSize()
  }
}
