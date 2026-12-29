<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/icon-dark.png">
  <img src="docs/icon-light.png" width="128" alt="Defacto app icon: a dial pointing at one of five dots">
</picture>

# Defacto

**The right browser for right now.**

</div>

One browser for work, another for the weekend. A light one for when the main one is buried under ninety tabs. If you switch between browsers, you know the routine: open System Settings, scroll, find the menu, pick, close.

Defacto puts that choice in your menu bar. Click it, pick a browser, and every link you open from then on goes there.

## What you get

- **All your browsers in one place.** Click the menu bar icon to see them, with the current one highlighted. Right-click one to open it, find it in the Finder, or hide it if you never use it. An Option-click hides it right away, and Settings brings it back.
- **The answer at a glance.** The menu bar icon shows the first letter of your default browser, so you know where links will open before you click.
- **A browser for each Focus.** Turn on Work and your work browser takes over. Turn it off and your own browser comes back.
- **A look you choose.** Pick from three icons, for the app and the menu bar. The original one follows light and dark mode.
- **No extra clicks, if you like.** Give it permission once, and Defacto answers the macOS confirmation for you.
- **In your language.** Defacto speaks English, Portuguese (Brazil and Portugal), Spanish, French, German and Dutch.
- **Nothing to set up.** Defacto finds your browsers by itself, and it doesn't collect any data.

## Get Defacto

Defacto needs macOS 27 or later.

1. Download the zip file from the [latest release](https://github.com/unnamedd/defacto/releases/latest) and open it.
2. Move **Defacto** to your **Applications** folder and open it. It appears in the menu bar.

Defacto checks for new versions by itself and shows them below the panel.

## Change browsers with a Focus

This is what Defacto was made for. You can also find these steps in the app: click the light bulb.

1. Open **System Settings > Focus** and choose a Focus, such as Work.
2. Click **Add Filter** and choose **Set Default Browser**.
3. Pick a browser for **During this Focus**. If you want to go back to a certain browser afterwards, pick one for **Outside this Focus** too.

While the Focus is on, a small moon marks the browser it chose.

Keep Defacto running so it can make the switch. **Open at Login**, in the settings under the gear button, takes care of that. If Defacto is closed when a Focus starts or ends, it catches up the next time you open it.

## Good to know

**Why does macOS ask me to confirm?** macOS asks before any app changes the default browser. You can answer it yourself each time, or let Defacto answer for you: click the gear, then **Set Up…**, and follow the steps.

**What does that permission allow?** To press a button in a macOS dialog, an app needs **System & App Protection Override**. On macOS 27.3 and later, you can give it in two sizes:

- **Only the dialog.** Defacto can control just `CoreServicesUIAgent`, the part of macOS that asks about your default browser. Try this one first.
- **Your whole Mac.** macOS lists five warnings, about your data, photos, browsing, apps and keyboard, and you have to accept them all. They belong to a single permission, so you can't pick only the ones an app needs.

Whichever you choose, Defacto only looks for the default browser dialog and presses the button with your new browser's name. It never reads your messages, photos or passwords. You can check that in [`ConfirmationDialog.swift`](Features/Sources/Platform/Confirmation/ConfirmationDialog.swift), and you can remove the permission at any time. Switching keeps working without it.

**Can I hide the menu bar icon?** Yes: click the gear and turn off **Show in Menu Bar**. Defacto keeps running, so a Focus still changes your browser, and a small bubble tells you when it did. When you need the panel, open Defacto again, for example with Spotlight. The icon is there while the panel is open, and leaves with it. To keep it, turn the switch back on.

**Why is one of my apps missing?** Defacto lists only real web browsers. Apps that can open a link but aren't browsers are left out, and so are private copies that other apps keep in hidden folders.

## Help make it better

Found a bug, or have an idea? Click **Send Feedback** in the settings, or [open an issue](https://github.com/unnamedd/defacto/issues/new/choose). Pull requests are welcome too, and [CONTRIBUTING.md](CONTRIBUTING.md) helps you get started. [CHANGELOG.md](CHANGELOG.md) tells what changed in each version.

<details>
<summary><strong>Build it yourself</strong></summary>

You need Xcode 27.3 or later.

1. Copy `User.xcconfig.template` to `User.xcconfig` and set your team ID.
2. Open `Defacto.xcworkspace` and run the `Defacto` scheme.

The Xcode project in `App` only connects the pieces. The code lives in the Swift package in `Features`:

| Module | What it does |
|---|---|
| `Core` | Models, protocols and the switching logic |
| `Platform` | The macOS calls behind Core's protocols |
| `MenuUI` | The panel, its cards and the menu bar icon |
| `Focus` | The filter shown in System Settings |
| `Updates` | Checks for new versions with [Sparkle](https://sparkle-project.org) |

Run the tests with `xcrun swift test --package-path Features`.

</details>

## License

Defacto is free and open source (no need to pay $6 for another one 😉), under the [MIT License](LICENSE). [ACKNOWLEDGMENTS.md](ACKNOWLEDGMENTS.md) has the licenses of the software it includes.
