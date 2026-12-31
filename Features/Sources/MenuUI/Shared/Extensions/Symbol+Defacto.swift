//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem

/// The SF Symbols that only Defacto uses. The design system has the ones that every app needs.
extension Symbol {
  static let brush = Symbol("paintbrush.fill")
  static let check = Symbol("checkmark.circle.fill")
  static let checkOutline = Symbol("checkmark.circle")
  static let click = Symbol("cursorarrow.click.2")
  static let copy = Symbol("doc.on.doc")
  static let download = Symbol("arrow.down.circle")
  static let downloadFilled = Symbol("arrow.down.circle.fill")
  static let folder = Symbol("folder")
  static let gear = Symbol("gearshape")
  static let globe = Symbol("globe")
  static let hand = Symbol("hand.raised.fill")
  static let hide = Symbol("eye.slash")
  static let hideFilled = Symbol("eye.slash.fill")
  static let letter = Symbol("character.square.fill")
  static let lightbulb = Symbol("lightbulb")
  static let moon = Symbol("moon.fill")
  static let openElsewhere = Symbol("arrow.up.forward.app")
  static let package = Symbol("shippingbox.fill")
  static let power = Symbol("power")
  static let retry = Symbol("arrow.clockwise")
  static let seal = Symbol("checkmark.seal.fill")
  static let search = Symbol("magnifyingglass")
  static let show = Symbol("eye")
  static let sliders = Symbol("slider.horizontal.3")
  static let sparkles = Symbol("sparkles")
  static let tap = Symbol("hand.tap.fill")
  static let tools = Symbol("wrench.and.screwdriver.fill")
  static let wand = Symbol("wand.and.stars")
  static let warning = Symbol("exclamationmark.triangle.fill")

  /// Every symbol above, so that a test can check that macOS has it.
  static let own: [Symbol] = [
    .brush,
    .check,
    .checkOutline,
    .click,
    .copy,
    .download,
    .downloadFilled,
    .folder,
    .gear,
    .globe,
    .hand,
    .hide,
    .hideFilled,
    .letter,
    .lightbulb,
    .moon,
    .openElsewhere,
    .package,
    .power,
    .retry,
    .seal,
    .search,
    .show,
    .sliders,
    .sparkles,
    .tap,
    .tools,
    .wand,
    .warning,
  ]
}
