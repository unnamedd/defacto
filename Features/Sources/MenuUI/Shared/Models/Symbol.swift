//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Every SF Symbol the app uses, so that a view never spells out a symbol's name.
enum Symbol: String, CaseIterable {
  case back = "chevron.left"
  case brush = "paintbrush.fill"
  case cancel = "xmark"
  case check = "checkmark.circle.fill"
  case checkmark
  case close = "xmark.circle.fill"
  case copy = "doc.on.doc"
  case download = "arrow.down.circle"
  case downloadFilled = "arrow.down.circle.fill"
  case gear = "gearshape"
  case globe
  case grid = "square.grid.2x2"
  case hand = "hand.raised.fill"
  case letter = "character.square.fill"
  case lightbulb
  case list = "list.bullet"
  case moon = "moon.fill"
  case openElsewhere = "arrow.up.forward.app"
  case package = "shippingbox.fill"
  case power
  case retry = "arrow.clockwise"
  case seal = "checkmark.seal.fill"
  case search = "magnifyingglass"
  case sliders = "slider.horizontal.3"
  case sparkles
  case tap = "hand.tap.fill"
  case tools = "wrench.and.screwdriver.fill"
  case wand = "wand.and.stars"
  case warning = "exclamationmark.triangle.fill"
}
