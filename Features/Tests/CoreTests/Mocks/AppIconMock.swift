import Core

final class AppIconMock: IconStyleStore, AppIconChanger {
  var style = IconStyle.dial
  private(set) var applied: [IconStyle] = []

  func apply(_ style: IconStyle) {
    applied.append(style)
  }
}
