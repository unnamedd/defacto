/// Changes the icon that the system shows for the app.
@MainActor
public protocol AppIconChanger {
  func apply(_ style: IconStyle)
}
