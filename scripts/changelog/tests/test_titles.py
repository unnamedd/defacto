import re
import unittest
from pathlib import Path

from titles import TYPES, parse

WORKFLOW = Path(__file__).resolve().parents[3] / ".github/workflows/pr-formatting-check.yml"


class TitleTests(unittest.TestCase):
    def test_accepts_every_type(self):
        for kind in TYPES:
            self.assertEqual(parse(f"{kind}: something"), (kind, "Something"))

    def test_accepts_a_scope_and_a_breaking_change(self):
        self.assertEqual(parse("fix(focus): Return to Safari"), ("fix", "Return to Safari"))
        self.assertEqual(parse("feat(menu bar)!: Need macOS 28"), ("feat", "Need macOS 28"))

    def test_refuses_other_titles(self):
        for title in ["Add a list", "feature: Add", "bugfix: Add", "feat:Add", "feat: ", "Feat: Add"]:
            self.assertIsNone(parse(title), title)

    def test_the_check_on_github_has_the_same_types(self):
        types = re.search(r"types: \|\n((?: {12}\w+\n)+)", WORKFLOW.read_text())
        self.assertEqual(types[1].split(), list(TYPES))
