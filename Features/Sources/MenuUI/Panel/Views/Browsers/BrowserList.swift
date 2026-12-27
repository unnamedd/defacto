import SwiftUI

struct BrowserList: View {
  let items: [BrowserItem]

  var body: some View {
    VStack(spacing: 2) {
      ForEach(items, id: \.identifier) { item in
        BrowserRow(item: item)
      }
    }
  }
}
