# Releasing Defacto

1. Run `python3 scripts/changelog write v0.2.0`. It adds a section to `CHANGELOG.md` from the pull requests merged since the last version, in place of the Unreleased one.
2. Read the section over and edit it as you like. This is what people read in the app and on GitHub.
3. Set `MARKETING_VERSION` in `App/Configs/Project.xcconfig` to the new version.
4. Commit both files, push, then push the tag `v0.2.0`.

The tag starts `.github/workflows/release.yml`. It stops right away if `CHANGELOG.md` has no section for the version. Otherwise it tests, signs and notarizes the app, then publishes it with that section as its notes.

## The changelog between releases

- `python3 scripts/changelog show` prints what changed since the last version, without writing anything.
- `python3 scripts/changelog write` puts it in `CHANGELOG.md` as **Unreleased**. Running it again starts that section over, so edit the text only once it has a version.

A merged pull request is one line, made from its title. The script asks GitHub (through `gh`) who wrote the commits, to thank them by account. It needs Python 3.10 or newer.
