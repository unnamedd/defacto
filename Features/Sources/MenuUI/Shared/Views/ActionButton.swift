//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The button for everything a card offers: an icon, a title and a highlight under the pointer.
///
/// Without a tint it is grey. The main action of a card has the accent color.
struct ActionButton: View {
  let title: LocalizedStringKey
  let symbol: Symbol
  var tint: Color?
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      ActionLabel(title: title, symbol: symbol, iconColor: tint ?? .secondary)
    }
    .buttonStyle(ActionButtonStyle(tint: tint))
  }
}
