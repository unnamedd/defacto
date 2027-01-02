# Releasing Defacto

1. Run `python3 scripts/changelog write v0.2.0`. It adds a section to `CHANGELOG.md` from the pull requests merged since the last version, in place of the Unreleased one.
2. Read the section over and edit it as you like. This is what people read in the app and on GitHub.
3. Set `MARKETING_VERSION` in `App/Configs/Project.xcconfig` to the new version.
4. Commit both files, push, then push the tag `v0.2.0`.

The tag starts `.github/workflows/release.yml`. It stops right away if `CHANGELOG.md` has no section for the version. Otherwise it tests, signs and notarizes the app, then publishes it with that section as its notes. The build number is the number of the workflow's run.

After that, it writes the new version and its checksum to `Casks/defacto.rb` in [homebrew-apps](https://github.com/unnamedd/homebrew-apps), for people who install Defacto with Homebrew. If only that part fails, the release is out already: fix the cause and choose **Re-run failed jobs**.

## Test run

To check signing and notarization without publishing anything, open **Actions > Release** on GitHub and click **Run workflow**, or run `gh workflow run release.yml`. It takes the version from `App/Configs/Project.xcconfig`, which needs its section in `CHANGELOG.md`.

When it finishes, download **Defacto-test-run** from the run's page. It has the notarized app and the update feed, and GitHub keeps it for seven days.

## Secrets

The workflow reads these from **Settings > Secrets and variables > Actions**:

| Secret | What it is |
|---|---|
| `DEVELOPER_ID_CERTIFICATE_BASE64` | The **Developer ID Application** certificate with its private key, exported from Keychain Access as a `.p12` file and encoded with `base64` |
| `DEVELOPER_ID_CERTIFICATE_PASSWORD` | The password of that file |
| `APPLE_TEAM_ID` | The ID of the developer team |
| `APP_STORE_CONNECT_API_KEY` | The text of the `.p8` file of a team key with the Developer role, for notarization |
| `APP_STORE_CONNECT_API_KEY_ID` | The ID of that key |
| `APP_STORE_CONNECT_API_ISSUER_ID` | The issuer ID shown above the team keys |
| `SPARKLE_PRIVATE_KEY` | The private half of `SPARKLE_PUBLIC_KEY` in `App/Configs/Defacto.xcconfig`, which signs the updates |
| `HOMEBREW_APPS_DEPLOY_KEY` | The private half of a deploy key with write access to `homebrew-apps`, and to nothing else |

The certificate expires on 26 January 2028. Apps that are already out keep working, but signing a new version needs a new certificate, and both of its secrets replaced.

Keep a copy of the Sparkle key somewhere safe. Without it, installed copies may not accept new versions.

## The changelog between releases

- `python3 scripts/changelog show` prints what changed since the last version, without writing anything.
- `python3 scripts/changelog write` puts it in `CHANGELOG.md` as **Unreleased**. Running it again starts that section over, so edit the text only once it has a version.

A merged pull request is one line, made from its title. The script asks GitHub (through `gh`) who wrote the commits, to thank them by account. It needs Python 3.10 or newer.
