import unittest

from document import insert, notes, section
from history import Change
from people import Person

DOCUMENT = "# Changelog\n\nIntroduction.\n\n## v0.1.0\n\n### New\n\n- First\n"
SECOND = "### New\n\n- Second\n"


class DocumentTests(unittest.TestCase):
    def test_groups_changes_and_leaves_out_the_rest(self):
        ana = [Person("Ana", login="ana")]
        text, unknown = section(
            "v0.2.0",
            [
                Change("fix: show the icon again (#3)", ana),
                Change("feat: Add a changelog (#2)", []),
                Change("fix: Close the card (#5)", []),
                Change("chore: Update tools (#4)", ana),
                Change("Quick change", []),
            ],
        )
        self.assertEqual(
            text,
            "## v0.2.0\n\n### New\n\n- Add a changelog (#2)\n\n"
            "### Fixed\n\n- Show the icon again (#3) (Thanks @ana)\n- Close the card (#5)\n",
        )
        self.assertEqual(unknown, ["Quick change"])

    def test_a_version_takes_the_place_of_unreleased(self):
        unreleased = insert(DOCUMENT, "Unreleased", "## Unreleased\n\n" + SECOND)
        self.assertEqual(unreleased, DOCUMENT.replace("## v0.1.0", "## Unreleased\n\n" + SECOND + "\n## v0.1.0"))
        # Writing it again does not add it twice.
        self.assertEqual(insert(unreleased, "Unreleased", "## Unreleased\n\n" + SECOND), unreleased)

        released = insert(unreleased, "v0.2.0", "## v0.2.0\n\n" + SECOND)
        self.assertEqual(released, unreleased.replace("## Unreleased", "## v0.2.0"))

    def test_never_replaces_a_version(self):
        with self.assertRaises(SystemExit):
            insert(DOCUMENT, "v0.1.0", "")

    def test_prints_the_notes_of_a_version(self):
        self.assertEqual(notes(DOCUMENT, "v0.1.0"), "### New\n\n- First\n")
        with self.assertRaises(SystemExit):
            notes(DOCUMENT, "v9.0.0")
