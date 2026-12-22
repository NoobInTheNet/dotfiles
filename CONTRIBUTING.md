# Contributing

This guide covers how a change gets from your machine to `main`. It applies to people and to
AI agents. One person maintains this repository, the account in
[`.github/CODEOWNERS`](.github/CODEOWNERS).

## Before you start

- **A bug or an idea:** open an issue with the form that fits. For a vulnerability, follow
  [`SECURITY.md`](SECURITY.md) and never open a public issue.
- **A new dependency, or a change to who owns state or how another flake imports a module:**
  open an issue first and agree on the approach. It can need a
  [decision record](docs/decisions/README.md).
- **Anything smaller:** send the pull request.

Everyone who takes part follows the [Code of Conduct](CODE_OF_CONDUCT.md).

Show how to reproduce a bug with the example host. Leave real account details, credentials, home
paths and machine inventories out of issues, patches and logs.

## Check a change

You need an Apple Silicon Mac with Nix and flakes enabled. Run these commands from the repository
root. Stage new files first so the flake includes them.

```sh
nix fmt
git diff
nix run --no-write-lock-file .#check
```

The [checks page](docs/reference/quality-checks.md) says what each check covers. To run the hooks
before each commit, use `git config --local core.hooksPath .githooks` in a trusted checkout.
Commit from `nix develop` so the hooks can find the pinned tools. Never use `--no-verify`. If a
hook refuses a commit, fix the cause.

## Commits

```text
type(scope): summary in the imperative

Why the change exists: the problem, and why this is the fix.

Assisted-by: <tool> (<model>)
Signed-off-by: Your Name <you@example.com>
```

- **Follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).** The
  body says why. The diff shows what.
- **Sign off every commit** with `git commit -s`. The `Signed-off-by` trailer certifies the
  [Developer Certificate of Origin 1.1](https://developercertificate.org/). There is no
  contributor license agreement, and you keep your copyright. Only a person signs off.
- **Sign every commit** with a key that GitHub can verify, using `git commit -S`. One unsigned
  commit on your branch blocks the merge.
- **Review your public Git name and address.** The commit and the sign-off publish them for good.
  The checks accept any address there. A GitHub `noreply` address keeps yours private.
- **Disclose AI help** with the `Assisted-by` trailer. Never name an AI in `Co-authored-by`.

## Pull requests

- **One pull request is one change.** Its title is a Conventional Commit, because the title
  becomes the commit subject on `main`.
- **Open it as a draft** and fill in the template. Mark it ready when the checks pass. CI
  [checks](docs/reference/quality-checks.md#pull-request-checks) the code, the title, the
  description, the sign-offs and the size.
- **Make dependent changes a stack:** one pull request for each layer, based on the branch below
  it. Each layer passes the checks alone. A stack needs branches in this repository, so from a
  fork send one layer at a time.
- **Update a branch by rebase.** Never merge the base branch into it.

## Size

Aim for 200 changed lines or fewer. The hard limits are 1,000 changed lines and 20 commits for each
pull request, and 1,000 changed lines for each commit. Additions and deletions both count,
including tests and documentation. Deleted files and pure renames do not count.

Split a larger change into a stack. A change that cannot be split, such as a license text or a
formatter run, can carry the `size-exempt` label. The maintainer adds the label and states the
reason in the pull request.

The numbers come from the `macrodoc` contributing guide, which lists
[the evidence for them][size-evidence].

[size-evidence]: https://github.com/sealambda/macrodoc/blob/c259aef71b01edb71a8b363711662c8367fad4af/CONTRIBUTING.md#why-these-limits

## Review and landing

- The maintainer reviews and lands every contribution.
- The maintainer's own changes also go through a pull request and the same checks. Nobody else
  can approve them yet. An approval becomes mandatory when a second maintainer joins.
- Answer review findings with new commits. They disappear on landing.
- Pull requests land by **Squash and merge**. Each one becomes a single commit that GitHub signs,
  and `main` stays linear. Nobody pushes to `main`.
- To undo a landed pull request, revert its commit in a new one.

## AI assistance

AI tools are welcome. A person answers for every contribution, and the maintainer follows the
same rules.

- **You are the author.** You have read and run the change, and you can explain every line.
- **Disclose it everywhere.** End a pull request, issue or comment that an AI helped write with
  the same `Assisted-by` line. Answer follow-up questions yourself.
- **No autonomous agents.** An agent does not open issues or pull requests, post comments or merge
  on its own. An agent that works for the maintainer opens drafts only.
- **Reproduce a security finding yourself** before you report it.

The maintainer can close AI output that nobody disclosed or reviewed. An agent also reads
[`AGENTS.md`](AGENTS.md).

## License

You contribute under the [Mozilla Public License 2.0](LICENSE). Start each new source file with the
same SPDX comment as its neighbors. Register a file that cannot hold one in
[`REUSE.toml`](REUSE.toml).
