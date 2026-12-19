# Update dependencies

Start from a clean checkout. For this repository, update the inputs together within their
release branches and review the new revisions.

```sh
nix flake update
git diff -- flake.lock
nix run --no-write-lock-file .#check
```

Keep an update only after the checks pass and you understand the changes. Leave state versions
alone during a routine update.

In a [downstream flake](import-a-module.md), update the public input and build the actual host
before switching.

```sh
nix flake update dotfiles
git diff -- flake.lock
nix build --no-link --no-write-lock-file .#darwinConfigurations.workstation.system
```
