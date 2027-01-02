<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/icon-dark.png">
  <img src="docs/icon-light.png" width="128" alt="Defacto app icon: a dial pointing at one of five dots">
</picture>

# Defacto

**The right browser for right now.**

Switch your Mac's default browser with one click, or let your Focus do it.

**[Download](https://github.com/unnamedd/defacto/releases/latest)** · macOS 27 or later · Free and open source

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/panel-dark.png">
  <img src="docs/images/panel-light.png" width="640" alt="The Defacto panel below the menu bar, with four browsers and Safari selected, and the settings in a card below it">
</picture>

</div>

One browser for work, another for the weekend. A light one for when the main one is buried under ninety tabs. If you switch between browsers, you know the routine: open System Settings, scroll, find the menu, pick, close.

Defacto puts that choice in your menu bar. Click it, pick a browser, and every link you open from then on goes there. The icon shows the first letter of your default browser, so you know where links will open before you click.

## A browser for each Focus

This is what Defacto was made for. Turn on Work, and your work browser takes over. Turn it off, and your own browser comes back. A small moon marks the browser your Focus chose.

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/focus-dark.png">
  <img src="docs/images/focus-light.png" width="640" alt="The panel during a Focus: Firefox is selected and has a small moon">
</picture>

</div>

You set it up once. The steps are in the app too: click the light bulb, then **Set Up…** below the first tip.

1. Open **System Settings > Focus** and choose a Focus, such as Work.
2. Click **Add Filter** and choose **Set Default Browser**.
3. Pick a browser for **During this Focus**. If you want to go back to a certain browser afterwards, pick one for **Outside this Focus** too.

Keep Defacto running so it can make the switch. **Open at Login**, in the settings under the gear button, takes care of that. If Defacto is closed when a Focus starts or ends, it catches up the next time you open it.

### There when you need it, gone when you don't

If your Focus does all the switching, you don't need an icon for it. Click the gear and turn off **Show in Menu Bar**. Defacto keeps working, and a small bubble tells you when your browser changed. Swipe it away, and it leaves as fast as your fingers do.

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/bubble-dark.png">
  <img src="docs/images/bubble-light.png" width="640" alt="A small bubble below the menu bar: Firefox, set as default by Defacto">
</picture>

</div>

When you need the panel, open Defacto again, for example with Spotlight. The icon is there while the panel is open, and leaves with it. To keep it, turn the switch back on.

## Make it yours

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/icons-dark.png">
  <img src="docs/images/icons-light.png" width="640" alt="The three app icons, Selector Dial, Crowned Globe and One Click, each with its menu bar icon">
</picture>

</div>

- **Pick your icon.** There are three, for the app and the menu bar. The original one follows light and dark mode.
- **Keep only the browsers you use.** Right-click one to hide it, open it or show it in the Finder. An Option-click hides it right away, and the settings bring it back.
- **Skip the question.** macOS asks before any app changes the default browser. Give Defacto permission once, and it answers for you.
- **Use your language.** Defacto speaks English, Portuguese (Brazil and Portugal), Spanish, French, German and Dutch.

## Get Defacto

Defacto needs macOS 27 or later.

1. Download the zip file from the [latest release](https://github.com/unnamedd/defacto/releases/latest) and open it.
2. Move **Defacto** to your **Applications** folder and open it. It appears in the menu bar.

Or install it with [Homebrew](https://brew.sh), then open it from your **Applications** folder:

```sh
brew install --cask unnamedd/apps/defacto
```

Defacto checks for new versions by itself and shows them below the panel.

## Your Mac stays yours

Defacto doesn't collect any data. It only goes online to look for new versions and to download them.

It works without any special permission. Only if you want it to answer the macOS question for you, it needs one, and you decide how far that goes.

<details>
<summary><strong>What does that permission allow?</strong></summary>

To press a button in a macOS dialog, an app needs **System & App Protection Override**. On macOS 27.3 and later, you can give it in two sizes:

- **Only the dialog.** Defacto can control just `CoreServicesUIAgent`, the part of macOS that asks about your default browser. Try this one first.
- **Your whole Mac.** macOS lists five warnings, about your data, photos, browsing, apps and keyboard, and you have to accept them all. They belong to a single permission, so you can't pick only the ones an app needs.

Whichever you choose, Defacto only looks for the default browser dialog and presses the button with your new browser's name. It never reads your messages, photos or passwords. You can check that in [`ConfirmationDialog.swift`](Features/Sources/Platform/Confirmation/ConfirmationDialog.swift), and you can remove the permission at any time. Switching keeps working without it.

To set it up, click the gear, then **Set Up…** next to **Skip Confirmation**, and follow the steps.

</details>

<details>
<summary><strong>Why is one of my apps missing?</strong></summary>

Defacto lists only real web browsers. Apps that can open a link but aren't browsers are left out, and so are private copies that other apps keep in hidden folders.

</details>

## How it's built

Defacto is a small app, but macOS doesn't make all of it easy. If you like to read code, these are good places to start:

- **A filter in System Settings.** [`BrowserFocusFilter`](Features/Sources/Focus/Intents/BrowserFocusFilter.swift) uses App Intents, so you pick your browsers right where you set up a Focus.
- **One dialog, one button.** [`ConfirmationDialog`](Features/Sources/Platform/Confirmation/ConfirmationDialog.swift) is all it takes to answer the macOS question. It looks into a single system process and nowhere else.
- **A panel that opens by itself.** An app can't open the panel of its own menu bar icon, so [`HangingPanelPresenter`](https://github.com/unnamedd/design-system/blob/main/Sources/MenuBar/Panel/Window/HangingPanelPresenter.swift) shows the same SwiftUI view in a window that looks and behaves like it.
- **A bubble that follows your hand.** [`Swipe`](https://github.com/unnamedd/design-system/blob/main/Sources/DesignSystem/Swipe/Models/Swipe.swift) measures the speed of your fingers, and [`SwipeExit`](https://github.com/unnamedd/design-system/blob/main/Sources/DesignSystem/Swipe/Models/SwipeExit.swift) lets the bubble leave at that speed.

The Xcode project in `App` only connects the pieces. The code lives in the Swift package in `Features`:

| Module | What it does |
|---|---|
| `Core` | Models, protocols and the switching logic |
| `Platform` | The macOS calls behind Core's protocols |
| `MenuUI` | The panel, its cards and the menu bar icon, in SwiftUI |
| `Focus` | The filter shown in System Settings |

The glass, the cards, the bubble and many parts inside them, such as the settings and the tips, come from [Design System](https://github.com/unnamedd/design-system), which Defacto shares with other apps. It's the only dependency, and it brings [Sparkle](https://sparkle-project.org), which checks for new versions.

### Build it yourself

You need Xcode 27.3 or later.

1. Copy `User.xcconfig.template` to `User.xcconfig` and set your team ID.
2. Open `Defacto.xcworkspace` and run the `Defacto` scheme.

Run the tests with `xcrun swift test --package-path Features`.

## Help make it better

Found a bug, or have an idea? Click **Send Feedback** in the settings, or [open an issue](https://github.com/unnamedd/defacto/issues/new/choose). Pull requests are welcome too, and [CONTRIBUTING.md](CONTRIBUTING.md) helps you get started. [CHANGELOG.md](CHANGELOG.md) tells what changed in each version.

## License

Defacto is free and open source (no need to pay $6 for another one 😉), under the [MIT License](LICENSE). [ACKNOWLEDGMENTS.md](ACKNOWLEDGMENTS.md) has the licenses of the software it includes.
