"""What git knows about the changes since the last version. It only reads."""

import re
import subprocess
from dataclasses import dataclass, field
from pathlib import Path

from people import Person, co_authors, logins, recognize

FORMAT = "--format=%H%x1f%P%x1f%an%x1f%ae%x1f%s%x1f%b%x1e"
MERGE = re.compile(r"Merge pull request #(?P<number>\d+)")
REMOTE = re.compile(r"(https://github\.com/|(ssh://)?git@github\.com[:/])(?P<name>[^/]+/[^/]+?)(\.git)?/?")


@dataclass
class Commit:
    sha: str
    parents: list[str]
    author: Person
    subject: str
    body: str = ""
    # For a merge: the commits it brought in.
    merged: list["Commit"] = field(default_factory=list)

    def __post_init__(self):
        self.people = [self.author, *co_authors(self.body)]


@dataclass
class Change:
    title: str
    people: list[Person]


def changes(commits):
    """A merged pull request is one change, named by its title. So is a commit made on the main branch."""
    found = []
    for commit in commits:
        if not commit.merged:
            found.append(Change(commit.subject, commit.people))
            continue

        title = next((line.strip() for line in commit.body.splitlines() if line.strip()), None)
        pull_request = MERGE.match(commit.subject)
        number = f" (#{pull_request['number']})" if pull_request else ""

        if title and pull_request:
            people = [person for merged in commit.merged for person in merged.people]
            found.append(Change(title + number, people))
        else:
            # A merge that says nothing by itself, such as one made by `git pull`.
            found += [Change(change.title + number, change.people) for change in changes(commit.merged)]
    return found


def parse_log(output):
    commits = []
    for record in output.split("\x1e"):
        if record.strip():
            sha, parents, name, email, subject, body = record.lstrip("\n").split("\x1f")
            commits.append(Commit(sha, parents.split(), Person(name, email), subject, body.strip()))
    return commits


class Repository:
    def __init__(self, folder: Path):
        self.folder = folder

    @property
    def name(self):
        """`owner/name` on GitHub, or None."""
        remote = REMOTE.fullmatch(self.git("remote", "get-url", "origin", default="").strip())
        return remote["name"] if remote else None

    @property
    def owner(self):
        return self.name.split("/")[0] if self.name else None

    def changes(self):
        """The changes on the main branch since the last version, oldest first."""
        head = self.git("rev-parse", "--verify", "HEAD", default="").strip()
        if not head:
            raise SystemExit("There are no commits yet.")

        start = self.git("describe", "--tags", "--abbrev=0", "--match", "v*", default="").strip()
        commits = self.log("--first-parent", f"{start}..HEAD" if start else "HEAD")
        for commit in commits:
            if len(commit.parents) > 1:
                commit.merged = self.log("--no-merges", f"{commit.parents[0]}..{commit.parents[1]}")

        if self.name:
            everything = [*commits, *(merged for commit in commits for merged in commit.merged)]
            accounts = logins(self.name, start, head)
            for commit in everything:
                commit.author.login = accounts.get(commit.sha, commit.author.login)
            recognize([person for commit in everything for person in commit.people])
        return changes(commits)

    def log(self, *arguments):
        return parse_log(self.git("log", "--reverse", FORMAT, *arguments))

    def git(self, *arguments, default=None):
        result = subprocess.run(["git", "-C", self.folder, *arguments], capture_output=True, text=True)
        if result.returncode == 0:
            return result.stdout
        if default is None:
            raise SystemExit(result.stderr.strip())
        return default
