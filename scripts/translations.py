"""Checks that every text in the app has a translation.

  python3 scripts/translations.py <derived data>

Build the app first, with that folder as `-derivedDataPath`. The compiler lists the texts there.
"""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "App/Resources/Localizable.xcstrings"

# Headings that come from CHANGELOG.md, so the compiler does not know them.
CHANGELOG_HEADINGS = {"New", "Improved", "Fixed"}

# What a translation has to keep: the places for values, and the names in bold.
MARKS = re.compile(r"%(?:\d+\$)?(?:@|lld)|\*\*")


def texts_in_code(derived_data):
    """Every text the compiler found in this project's own files."""
    texts = set()
    for path in derived_data.rglob("*.stringsdata"):
        data = json.loads(path.read_text())
        source = Path(data.get("source", ""))
        # Packages from GitHub are downloaded into the build folder, and bring their own translations.
        is_own = source.is_relative_to(ROOT) and "SourcePackages" not in source.parts
        if is_own and source.exists():
            texts |= {entry["key"] for entries in data["tables"].values() for entry in entries}
    return texts


def problems(catalog, texts):
    """What is wrong with the catalog, one line for each problem."""
    entries = catalog["strings"]
    languages = {language for entry in entries.values() for language in entry.get("localizations", {})}

    found = [f"Not in the catalog: {text}" for text in sorted(texts - entries.keys())]
    found += [f"No longer in the app: {text}" for text in sorted(entries.keys() - texts)]

    for text, entry in entries.items():
        if entry.get("shouldTranslate") is False:
            continue
        for language in sorted(languages):
            unit = entry.get("localizations", {}).get(language, {}).get("stringUnit", {})
            if unit.get("state") != "translated":
                found.append(f"Not translated ({language}): {text}")
            elif sorted(MARKS.findall(unit["value"])) != sorted(MARKS.findall(text)):
                found.append(f"Other placeholders or bold words ({language}): {text}")
    return found


def main():
    if len(sys.argv) != 2:
        raise SystemExit(__doc__.strip())

    texts = texts_in_code(Path(sys.argv[1]))
    if not texts:
        raise SystemExit(f"No texts in {sys.argv[1]}. Build the app into that folder first.")

    found = problems(json.loads(CATALOG.read_text()), texts | CHANGELOG_HEADINGS)
    if found:
        raise SystemExit("\n".join(found))
    print("Every text is translated.")


if __name__ == "__main__":
    main()
