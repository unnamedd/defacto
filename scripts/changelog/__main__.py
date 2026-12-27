"""Writes CHANGELOG.md from the titles of merged pull requests.

  python3 scripts/changelog show             print what changed since the last version
  python3 scripts/changelog write            put that in CHANGELOG.md, as Unreleased
  python3 scripts/changelog write v0.2.0     the same for a version, in place of Unreleased
  python3 scripts/changelog notes v0.2.0     print a version's section, for its GitHub release
"""

import sys
from pathlib import Path

from document import UNRELEASED, insert, notes, section
from history import Repository

ROOT = Path(__file__).resolve().parents[2]
CHANGELOG = ROOT / "CHANGELOG.md"


def new_section(version):
    repository = Repository(ROOT)
    text, unknown = section(version, repository.changes(), repository.owner)
    for title in unknown:
        print(f"Left out, because it has no type: {title}", file=sys.stderr)
    return text


def write(version):
    CHANGELOG.write_text(insert(CHANGELOG.read_text(), version, new_section(version)))
    print(f"CHANGELOG.md has a section for {version}. Read it over before you commit it.")


match sys.argv[1:]:
    case ["show"]:
        print(new_section(UNRELEASED), end="")
    case ["write"]:
        write(UNRELEASED)
    case ["write", version]:
        write(version)
    case ["notes", version]:
        print(notes(CHANGELOG.read_text(), version), end="")
    case _:
        raise SystemExit(__doc__.strip())
