# Contributing

Keep each change focused on one behavior. Show how to reproduce a bug with the example host.
Leave real account details, credentials and machine inventories out of reports and patches.

## Check a change

On an Apple Silicon Mac with Nix and flakes enabled, run these commands from the repository root.
Stage new files first so the flake includes them.

```sh
nix fmt
git diff
nix run --no-write-lock-file .#check
```

Review the [checks](docs/reference/quality-checks.md) and the staged diff before committing.
To use the optional hooks, run `git config --local core.hooksPath .githooks` in a trusted
checkout. Commit from `nix develop` so the hooks can find the pinned tools.

## Prepare a commit

Use [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) with an
imperative subject and a body that explains why the change matters. Each commit should pass
the checks on its own.

Review your public Git name and address. Both the commit and the sign-off publish them for good.
The checks accept any address there, and a GitHub `noreply` address keeps yours private.
Read the [Developer Certificate of Origin](https://developercertificate.org/) and add your own
`Signed-off-by` trailer with `git commit -s` if you can certify the change. Use `-S` to sign
with your configured key.
