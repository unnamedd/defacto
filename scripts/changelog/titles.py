"""The titles of pull requests: `feat: Add a list of browsers`."""

import re

# Each type of change, and the heading it gets in the changelog. Types without a heading are left out,
# because they change nothing for the people who use the app.
#
# .github/workflows/pr-formatting-check.yml has the same types. A test compares the two.
TYPES = {
    "feat": "New",
    "improve": "Improved",
    "perf": "Improved",
    "fix": "Fixed",
    "docs": None,
    "style": None,
    "refactor": None,
    "test": None,
    "build": None,
    "ci": None,
    "chore": None,
    "revert": None,
}
HEADINGS = ["New", "Improved", "Fixed"]

TITLE = re.compile(r"(?P<type>\w+)(\([^()]*\))?!?: (?P<text>\S.*)")


def parse(title):
    """The type and the text of a title, or None if it does not follow the rules."""
    match = TITLE.fullmatch(title.strip())
    if match is None or match["type"] not in TYPES:
        return None
    text = match["text"]
    return match["type"], text[0].upper() + text[1:]
