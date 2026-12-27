import unittest

from history import REMOTE, Commit, changes, parse_log
from people import Person

ANA = Person("Ana", "ana@example.com")


def commit(subject, body="", merged=()):
    return Commit("1", [], ANA, subject, body, list(merged))


class HistoryTests(unittest.TestCase):
    def titles(self, *commits):
        return [change.title for change in changes(commits)]

    def test_a_squashed_pull_request_is_one_change(self):
        self.assertEqual(self.titles(commit("feat: Add shortcuts (#3)")), ["feat: Add shortcuts (#3)"])

    def test_a_merged_pull_request_is_one_change_with_its_title(self):
        merge = commit("Merge pull request #12 from ana/keys", "feat: Add shortcuts", [commit("Try"), commit("Fix")])
        self.assertEqual(self.titles(merge), ["feat: Add shortcuts (#12)"])

    def test_a_merge_that_says_nothing_gives_what_it_brought_in(self):
        merge = commit("Merge branch 'main'", merged=[commit("feat: One"), commit("fix: Two")])
        self.assertEqual(self.titles(merge), ["feat: One", "fix: Two"])

    def test_reads_what_git_prints(self):
        output = "a\x1fb c\x1fAna\x1fana@example.com\x1ffeat: One\x1fBody\n\x1e\nd\x1f\x1fBo\x1f\x1ffix: Two\x1f\x1e\n"
        first, second = parse_log(output)
        self.assertEqual((first.sha, first.parents, first.body), ("a", ["b", "c"], "Body"))
        self.assertEqual((second.author.name, second.subject), ("Bo", "fix: Two"))

    def test_finds_the_repository_on_github(self):
        for remote in ["https://github.com/ana/app.git", "git@github.com:ana/app.git", "https://github.com/ana/app"]:
            self.assertEqual(REMOTE.fullmatch(remote)["name"], "ana/app")
