import unittest

from people import Person, co_authors, recognize, thanks

ANA = Person("Ana", "ana@example.com", "ana")
BO = Person("Bo", "1234+bo@users.noreply.github.com")


class PeopleTests(unittest.TestCase):
    def test_thanks_each_person_once(self):
        self.assertEqual(thanks([ANA, ANA], "owner"), " (Thanks @ana)")
        self.assertEqual(thanks([ANA, BO], "owner"), " (Thanks @ana and @bo)")
        self.assertEqual(thanks([ANA, BO, Person("Cy")], "owner"), " (Thanks @ana, @bo and Cy)")

    def test_a_name_that_is_an_account_is_the_same_person(self):
        self.assertEqual(thanks([ANA, Person("ana", "other@example.com")], "owner"), " (Thanks @ana)")

    def test_recognizes_a_co_author_by_their_email_address(self):
        co_author = Person("Ana B.", "Ana@example.com")
        recognize([ANA, co_author, Person("Cy")])
        self.assertEqual(co_author.login, "ana")

    def test_does_not_thank_the_owner_or_tools(self):
        tools = [Person("dependabot[bot]"), Person("Assistant", "noreply@example.com")]
        self.assertEqual(thanks([ANA, *tools], "ana"), "")

    def test_reads_co_authors(self):
        found = co_authors("Text\n\nCo-authored-by: Bo <1234+bo@users.noreply.github.com>\nSee: https://example.com")
        self.assertEqual(found, [BO])
        self.assertEqual(found[0].login, "bo")
