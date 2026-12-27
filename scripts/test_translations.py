import unittest

from translations import problems


def entry(**translations):
    units = {language: {"stringUnit": {"state": "translated", "value": text}} for language, text in translations.items()}
    return {"localizations": units}


class TranslationTests(unittest.TestCase):
    def test_accepts_a_complete_catalog(self):
        catalog = {"strings": {"Quit": entry(de="Beenden", fr="Quitter"), "%@": {"shouldTranslate": False}}}
        self.assertEqual(problems(catalog, {"Quit", "%@"}), [])

    def test_finds_texts_that_are_missing_or_no_longer_used(self):
        self.assertEqual(
            problems({"strings": {"Old": entry(de="Alt")}}, {"New"}),
            ["Not in the catalog: New", "No longer in the app: Old"],
        )

    def test_finds_a_missing_language(self):
        catalog = {"strings": {"Quit": entry(de="Beenden", fr="Quitter"), "Back": entry(de="Zurück")}}
        self.assertEqual(problems(catalog, {"Quit", "Back"}), ["Not translated (fr): Back"])

    def test_finds_lost_values_and_bold_words(self):
        catalog = {"strings": {"You have %@": entry(de="Du hast"), "Click **OK**": entry(de="Klicke auf OK")}}
        self.assertEqual(len(problems(catalog, set(catalog["strings"]))), 2)
