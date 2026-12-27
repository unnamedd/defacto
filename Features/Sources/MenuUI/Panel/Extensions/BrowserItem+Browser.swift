import Core

@MainActor
extension BrowserItem {
  init(_ browser: Browser, switcher: BrowserSwitcher, icons: any BrowserIconProvider) {
    self.init(
      identifier: browser.identifier,
      name: browser.name,
      icon: icons.icon(for: browser),
      isDefault: switcher.isDefault(browser),
    ) {
      Task {
        await switcher.switchDefault(to: browser)
      }
    }
  }
}
