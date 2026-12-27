# Contributing to Defacto

Thank you for helping! [README.md](README.md) explains how to build the app and what each module does.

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

## Shared views

Look in `MenuUI/Card` and `MenuUI/Shared` before you write a new view:

- **`Card`** is every card below the panel, with its title, back arrow and close button. **`CardScrollView`** is for long content.
- **`ActionButton`** is a button with a title. **`IconButton`** is one with only an icon. **`WebLink`** opens a page. All of them light up under the pointer.
- **`Symbol`** lists every SF Symbol the app uses. Add new ones there, instead of writing a symbol's name in a view.
- **`AccentSwitchStyle`**, **`AccentCheckboxStyle`** and **`AccentBarStyle`** replace the controls that macOS draws grey in a card.

Colors follow the user's accent color. Only a permission that is on is green.

## Translations

Every text is in `App/Resources/Localizable.xcstrings`, for the whole app. Open it in Xcode to improve a translation or to add a language. Names from System Settings, such as **Add Filter**, need the exact words macOS uses in that language.

When you add or change a text in the code, add it to the catalog too, with its translations. Xcode doesn't do that by itself, because the views are in a package. This tells you what is missing:

```sh
xcodebuild build -workspace Defacto.xcworkspace -scheme Defacto -derivedDataPath .build/app
python3 scripts/translations.py .build/app
```

Text that isn't a `LocalizedStringKey` needs `String(localized:)`. The changelog stays in English.

## Before you open a pull request

```sh
swiftformat --lint .
swiftlint --strict
xcrun swift test --package-path Features
python3 -m unittest discover -s scripts
python3 -m unittest discover -s scripts/changelog
```
