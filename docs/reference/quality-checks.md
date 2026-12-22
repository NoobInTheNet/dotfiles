# Quality checks

Run commands from the repository root on Apple Silicon.

| Command | Scope |
| --- | --- |
| `nix run --no-write-lock-file .#check` | Git checks followed by the flake checks |
| `nix flake check --no-write-lock-file` | Build and check the tracked source |
| `nix fmt` | Apply available fixes in the checkout |
| `nix fmt -- --ci` | Format and fail if files change |
| `nix run .#prose` | Report prose and local link errors in the checkout |
| `nix develop` | Open a shell with the pinned tools |

## Git checks

The [gate](../../tasks/check/gate) rejects untracked files outside Git's ignore rules and checks
both staged and unstaged diffs for whitespace errors. Once a commit exists, Gitleaks scans
the history of the current branch and its commit messages. Cocogitto checks those messages
apart from merges.

[Message rules](../../.gitleaks-messages.toml) extend the [file rules](../../.gitleaks.toml).
They accept any email address in a `Signed-off-by` or `Co-authored-by` trailer, because the
sign-off needs one. Everywhere else a personal address fails, and so does a secret on any line.
No check reads the author and committer fields.

The [pre-commit hook](../../.githooks/pre-commit) checks staged changes for whitespace and leaks.
The [message hook](../../.githooks/commit-msg) checks the proposed message for leaks and format.
The author reviews the rationale, identity and sign-off.

## Flake checks

- `host` builds the example system and its Home Manager generation.
- `workstation` builds the [showcase](../../hosts/showcase.nix) with all optional modules.
- `builder-state` runs the pre-activation script in a temporary directory. It checks that an
  existing builder disk stops activation and survives the attempt.
- `home` evaluates portable Home Manager modules on `aarch64-darwin`, `aarch64-linux`
  and `x86_64-linux`. It checks that the example leaves the GUI apps out. On Darwin it also
  checks the generated Zsh syntax, completion cache lifecycle, Git identity and Zed servers.
- `treefmt` runs the [configured tools](../../nix/treefmt.nix) on a writable copy.
- `prose` rejects any Vale alert and checks local links and fragments with lychee.
- `prose-integration` checks the Git index and message hook with a disposable repository.
- `home-audit` checks a disposable home with unusual names, XDG overrides and a linked parent.
- `agents` checks the instructions, both skills and permissions in each generated profile.
- `signing` checks the generated Git identity, signer and trust file with a synthetic public key.
- `services` checks the search launcher with a probe, private file access and inference arguments.
  Neither service starts during the check.
- `decisions` checks the structure and chosen option of each architecture decision.
- `messages` commits to a disposable repository. The hooks must accept an ordinary identity and
  reject a token or personal address in a message, and an address in a file.
- `licenses` checks with `reuse lint` that every file names its license and copyright holder.
  It also checks that `LICENSE` matches the copy in `LICENSES`.
- `workflows` checks both workflows with actionlint and zizmor in offline mode.
- `privacy` scans the source with Gitleaks and [local rules](../../.gitleaks.toml) for account paths,
  email addresses and SSH public keys.

## Pull request checks

Two status checks must pass before a pull request can land.

`ci` comes from [`ci.yml`](../../.github/workflows/ci.yml), which also runs on `main`. It passes
when both of its jobs succeed:

- `check` runs the full check on a hosted Mac.
- `secrets` scans the history with Gitleaks and its default rules. The scanner comes from a pinned
  [workflow in another repository](https://github.com/sealambda/.github/blob/467db2002c9e9ee93f689f8d47b2effd7ef02495/.github/workflows/secrets.yml),
  so a pull request can loosen it only with a visible change to `ci.yml`.

`pull request text` comes from [`pull-request-text.yml`](../../.github/workflows/pull-request-text.yml).
It runs again after an edit of the title, the description or a label. It checks that

- the description keeps the sections of the template and every self-review box is ticked
- Cocogitto accepts the title and description as a commit message, and Gitleaks finds no leak there
- every commit has a sign-off, and none names an AI in `Co-authored-by`
- the change and each commit stay within the [size limits](../../CONTRIBUTING.md#size), unless the
  pull request has the `size-exempt` label

## External links

External links require a separate online check with `nix develop -c lychee --include-fragments .`.
