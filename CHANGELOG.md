# Changelog

What changed in each version of Defacto, newest first. You can read it in the app too: open the settings and click **What's New**.

`python3 scripts/changelog write` adds a section from the merged pull requests, to edit as you like. A release on GitHub takes its section as its notes.

## v0.3.0

### New

- Find your way around the settings faster. They are in groups now, each with a small symbol in front.
- Move between cards more naturally. They slide, and you can swipe back with two fingers.

### Improved

- Text in the cards is sharper and easier to read, in light and dark mode, whatever is behind the glass.
- The tips are shorter. The steps for a Focus are in a card of their own, one click away.
- **Switch Without Confirming** is now called **Skip Confirmation**.

### Fixed

- Defacto stays in the list when you add a filter to a Focus, also after you choose another icon. Before, it could be missing.

## v0.2.1

### Fixed

- Answer the macOS question for browsers like Brave, whose name there is shorter (#1) (Thanks @breferrari)

## v0.2.0

### New

- Hide the browsers you never use. Right-click one and choose **Hide from the List**, or just Option-click it. You can bring it back in the settings.
- Right-click a browser to open it or show it in the Finder, without making it your default.
- See which browser your Focus chose. It has a small moon while the Focus is on.
- Use the keyboard: `Command+?` opens the tips, `Command+U` checks for updates, and Return answers the question before quitting. Point at an icon to see its keys.
- Hide the menu bar icon in the settings if you only use Defacto with a Focus. Open Defacto again when you need the panel.
- See a small bubble when a new version is here. If you hid the menu bar icon, it also tells you when your Focus changed the browser.
- Keep an eye on the name below your browsers. It moves a little now and then.

### Improved

- The panel is simpler: just your browsers in a grid, with the app's name below. The list is gone.
- Browser icons are as sharp as in the Dock, and the menu bar icon is narrower and sharper.
- The checkmark moves to your new default browser with a small animation, and browsers come and go smoothly.
- Point at an icon below the browsers, and it lights up in its own color. The tips have colorful icons too.
- Cards are made of the same glass as the panel above them, so the two look like one.
- Click anywhere in the panel to close a card, or press Escape. Press it again to close the panel.
- When you quit during a Focus, Defacto tells you if your browser can't change back until you open it again.

### Fixed

- The panel opens again after System Settings started Defacto, for example when you add its filter to a Focus. Before, a click on the icon seemed to do nothing.
- `Command+Q` asks before quitting too, like the button does.
- A card is still there when you close the panel and open it again soon after.

## v0.1.1

### Improved

- Follow the steps for System Settings without losing them. They stay on screen, right below the menu bar, until you're done.
- See only the steps you need when you set up a Focus, in a card of their own.
- The guide for the automatic confirmation closes by itself once you've given the permission.
- "You're all set" goes away by itself when there is no update.

### Fixed

- Cards no longer hang below an empty space after the panel closes.

## v0.1.0

The first version.

### New

- Switch your default browser from the menu bar, with a grid or a list of the browsers on your Mac.
- See the first letter of your default browser in the menu bar.
- Use one browser during a Focus and another one outside it, with the **Set Default Browser** filter.
- See each browser with the icon you chose for it, if it keeps that choice where Defacto can read it.
- Choose between three icons for the app and the menu bar: Selector Dial, Crowned Globe and One Click.
- Let Defacto answer the macOS confirmation for you. A guide leads you through the permission.
- Check for updates and follow the download in a card below the panel.
- Open Defacto at login.
- Quit without surprises: Defacto asks first, until you tell it not to.
- Find tips in the app for the things that are easy to miss, such as Focus.
- Read what changed in each version, right in the app.
- Send feedback from the settings, with the versions of Defacto and macOS already filled in.
- Use Defacto in English, Portuguese (Brazil and Portugal), Spanish, French, German or Dutch.
