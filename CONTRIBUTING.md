# Contributing to Defacto

Thank you for helping! [README.md](README.md) explains how to build the app and what each module does.

## The debug version

Debug builds are an app of their own: **Defacto Debug**, with a badge on each of its app icons and an orange icon in the menu bar. It has its own settings, permission and Focus filter, so it can run next to the Defacto you use every day. It never checks for updates.

If you hide its icon, an orange ladybug takes its place, so that you don't forget it is running. Click it to open the panel. Two ladybugs, or a ladybug next to the orange icon, mean that two copies are running. Quit one, because macOS doesn't tell either of them about a Focus then.

Both apps change the same default browser. If you test a Focus, set up the filter of only one of them.

## Pull request titles

The title of a pull request becomes a line in [CHANGELOG.md](CHANGELOG.md), which people also read in the app. Write it for them, and start it with a type:

| Type | Use it for | In the changelog |
|---|---|---|
| `feat:` | Something new | New |
| `improve:` or `perf:` | Something that got better or faster | Improved |
| `fix:` | Something that works again | Fixed |
| `docs:`, `style:`, `refactor:`, `test:`, `build:`, `ci:`, `chore:`, `revert:` | Everything that changes nothing for the people who use the app | No |

You can name the area in parentheses: `fix(focus): Return to the right browser`. A check on each pull request tells you when the type is missing or unknown.

The line also thanks everyone who wrote the commits: `Return to the right browser (#12) (Thanks @ana)`.

## Where files go

Each module has a folder for each feature, such as `Browser` or `Settings`. Inside it, files are grouped by what they are:

- **`Models`**, **`Protocols`**, **`Views`**, **`ViewModels`** and **`Extensions`**. The feature's main types stay directly in its folder.
- **Extensions** are named after the type and what they add: `Browser+Initial.swift`.
- **View models** belong to their view: `BrowserPanel+ViewModel.swift` holds `BrowserPanel.ViewModel`.
- **Tests** follow the same feature folders.
- **Private functions** go into a `private extension` below the type, in the same file. Only an `@objc` function of a generic class has to stay inside, because Swift does not allow it in an extension. SwiftLint checks this.

### Sections

`// MARK: -` divides a file, so that Xcode's jump bar shows what is in it:

- **Extensions** each get one. A type's own private extension is `// MARK: - Private Methods`, and one of another type is named after it: `// MARK: - Bundle Extension`.
- **Types with properties, an initializer and methods** have these sections, in this order: `Properties`, `Private Properties`, `Computed Properties`, `Initializer`, `Methods`. Leave out the ones that would be empty.
- **Long types** can name sections after what they do, such as `Downloading` and `Installing`.
- **Small types**, such as most views, need none.

## Shared views

Most of them come from [Design System](https://github.com/unnamedd/design-system), a package that Defacto shares with other apps. Look there and in `MenuUI/Shared` before you write a new view. A change to one of these belongs in that package:

- **`Card`** is every card below the panel, with its title, back arrow and close button. **`CardScrollView`** is for long content.
- **`ActionButton`** is a button with a title. **`IconButton`** is one with only an icon. **`WebLink`** opens a page. All of them light up under the pointer.
- **`Symbol`** is a name for an SF Symbol. Add new ones to `Symbol+Defacto.swift`, instead of writing a symbol's name in a view.
- **`SettingsGroup`** holds settings that belong together, with a **`SettingsRow`** or **`SettingsSwitch`** for each.
- **`TipsCard`** lists the tips, and **`GuideCard`** shows steps to follow next to System Settings.
- **`.secondaryText()`** and **`.accentText()`** keep text easy to read on glass. Use them instead of `.foregroundStyle` for a `Text` in a card.
- **`AccentSwitchStyle`**, **`AccentCheckboxStyle`** and **`AccentBarStyle`** replace the controls that macOS draws grey in a card.
- **`ChangelogCard`** and **`UpdateCard`** show what's new and the steps of an update. Defacto only passes in its changelog, name and version.

A new version of Design System goes into two places: `Features/Package.swift`, and the project's **Package Dependencies** in Xcode. If they differ, the project doesn't build. Commit `Features/Package.resolved` with them.

Colors follow the user's accent color. Only a permission that is on is green.

## Translations

Defacto's own texts are all in `App/Resources/Localizable.xcstrings`. Shared ones, such as **Open at Login**, are in Design System. Open the catalog in Xcode to improve a translation or to add a language. Names from System Settings, such as **Add Filter**, need the exact words macOS uses in that language.

When you add or change a text in the code, add it to the catalog too, with its translations. Xcode doesn't do that by itself, because the views are in a package. This tells you what is missing:

```sh
xcodebuild build -workspace Defacto.xcworkspace -scheme Defacto -derivedDataPath .build/app
python3 scripts/translations.py .build/app
```

Text that isn't a `LocalizedStringKey` needs `String(localized:)`. The changelog stays in English.

## Before you open a pull request

SwiftFormat and SwiftLint come from Homebrew: `brew install swiftformat swiftlint`.

```sh
swiftformat --lint .
swiftlint --strict
xcrun swift test --package-path Features
python3 -m unittest discover -s scripts
python3 -m unittest discover -s scripts/changelog
```
