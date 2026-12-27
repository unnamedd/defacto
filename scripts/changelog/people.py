"""Who made a change, so that the changelog can thank them."""

import subprocess
import sys
from dataclasses import dataclass

GITHUB_EMAIL = "@users.noreply.github.com"


@dataclass
class Person:
    name: str
    email: str = ""
    login: str | None = None

    def __post_init__(self):
        # GitHub's hidden addresses, such as 12345+ana@users.noreply.github.com, contain the account.
        if self.login is None and self.email.endswith(GITHUB_EMAIL):
            self.login = self.email.removesuffix(GITHUB_EMAIL).split("+")[-1]

    @property
    def label(self):
        return f"@{self.login}" if self.login else self.name

    @property
    def is_tool(self):
        """Bots and assistants, which write from an address that nobody reads."""
        is_bot = self.name.endswith("[bot]") or (self.login or "").endswith("[bot]")
        return is_bot or self.email.lower().startswith("noreply@")

    def is_same(self, other):
        # Some people use their account as their name.
        names = {(self.login or self.name).lower(), self.name.lower()}
        return (
            not names.isdisjoint({(other.login or other.name).lower(), other.name.lower()})
            or (self.email != "" and self.email.lower() == other.email.lower())
        )


def co_authors(body):
    """The people in a commit's `Co-authored-by: Ana <ana@example.com>` lines."""
    found = []
    for line in body.splitlines():
        key, _, person = line.partition(":")
        if key.strip().lower() == "co-authored-by" and person.strip():
            name, _, email = person.partition("<")
            found.append(Person(name.strip(), email.strip().rstrip(">")))
    return found


def recognize(people):
    """Gives co-authors their account, if another commit shows whose email address it is."""
    accounts = {person.email.lower(): person.login for person in people if person.email and person.login}
    for person in people:
        person.login = person.login or accounts.get(person.email.lower())


def thanks(people, owner):
    """` (Thanks @ana and @bo)`, each person once. The owner does not thank themselves."""
    thanked = []
    for person in people:
        if not person.is_tool and person.login != owner and not any(person.is_same(other) for other in thanked):
            thanked.append(person)
    labels = [person.label for person in thanked]
    if not labels:
        return ""
    listed = " and ".join([", ".join(labels[:-1]), labels[-1]] if len(labels) > 1 else labels)
    return f" (Thanks {listed})"


def logins(repository, start, end):
    """The GitHub account behind each commit. Without an answer from GitHub, people are thanked by name."""
    path = f"compare/{start}...{end}?per_page=100" if start else f"commits?sha={end}&per_page=100"
    commits = ".commits[]" if start else ".[]"
    query = f'{commits} | select(.author.login) | .sha + " " + .author.login'
    try:
        answer = subprocess.run(
            ["gh", "api", "--paginate", f"repos/{repository}/{path}", "--jq", query],
            capture_output=True,
            text=True,
            timeout=60,
            check=True,
        )
    except (OSError, subprocess.SubprocessError):
        print("GitHub did not say who wrote the commits, so people are thanked by name.", file=sys.stderr)
        return {}
    return dict(line.split(" ", 1) for line in answer.stdout.splitlines())
