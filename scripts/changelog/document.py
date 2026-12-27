"""CHANGELOG.md: an introduction, then a section for each version, newest first."""

import re

from people import thanks
from titles import HEADINGS, TYPES, parse

UNRELEASED = "Unreleased"


def section(version, changes, owner=None):
    """A version's section, and the titles it could not use."""
    lines_by_heading = {heading: [] for heading in HEADINGS}
    unknown = []
    for change in changes:
        parsed = parse(change.title)
        if parsed is None:
            unknown.append(change.title)
            continue
        kind, text = parsed
        if TYPES[kind] is not None:
            lines_by_heading[TYPES[kind]].append(f"- {text}{thanks(change.people, owner)}")

    lines = [f"## {version}"]
    for heading, entries in lines_by_heading.items():
        if entries:
            lines += ["", f"### {heading}", "", *entries]
    return "\n".join(lines) + "\n", unknown


def split(document):
    """The introduction, then each version with its section."""
    introduction, *parts = re.split(r"(?m)^(?=## )", document)
    return introduction, {part.splitlines()[0][3:].strip(): part for part in parts}


def insert(document, version, text):
    """Puts a section on top, in place of the unreleased one.

    It never replaces the section of a version, because those are edited by hand.
    """
    introduction, sections = split(document)
    sections.pop(UNRELEASED, None)
    if version in sections:
        raise SystemExit(f"CHANGELOG.md already has {version}.")
    return "\n".join([introduction.rstrip() + "\n", text] + (["".join(sections.values())] if sections else []))


def notes(document, version):
    """A section without its heading."""
    _, sections = split(document)
    if version not in sections:
        raise SystemExit(f"CHANGELOG.md has no section for {version}.")
    return sections[version].split("\n", 1)[1].strip() + "\n"
