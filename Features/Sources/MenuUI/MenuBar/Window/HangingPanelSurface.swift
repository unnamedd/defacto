//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

/// The panel on the glass that macOS puts behind it in the menu bar.
struct HangingPanelSurface: View {
  let viewModel: BrowserPanel.ViewModel
  let sizeChanged: () -> Void
  let close: () -> Void

  var body: some View {
    BrowserPanel(viewModel: viewModel, close: close)
      .fixedSize()
      .onGeometryChange(for: CGSize.self, of: \.size) { _ in sizeChanged() }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
      .modifier(PanelGlass())
  }
}
