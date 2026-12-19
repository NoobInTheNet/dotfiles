# dotfiles

This flake configures an Apple Silicon Mac with nix-darwin and manages one user profile with
Home Manager. The [example host](hosts/example.nix) sets up Zsh, Git, direnv and XDG directories.
The shell includes fuzzy file search, shared history and syntax highlighting. Git uses delta
for review. The example uses a fictional account and builds without a private repository or credentials.

## Build the example

From a checkout on an Apple Silicon Mac with Nix and flakes enabled, run

```sh
nix build --no-link --print-out-paths .#darwinConfigurations.example.system
```

The result is a system in the Nix store. This command leaves the running system alone.
**Do not activate the example.** It names a specific account and changes the Mac's hostname.

## Use it on your Mac

- [Walk through the first build](docs/tutorials/build-your-first-host.md) and inspect the result.
- [Import the core module](docs/how-to/import-a-module.md) into a flake you control.
- [Reuse individual Home Manager modules](docs/how-to/reuse-home-modules.md) on macOS or Linux.
- [Choose optional integrations](docs/how-to/enable-integrations.md) for Touch ID, Finder,
  Nix maintenance, a Linux builder, Ghostty or Zed.
- [Review the activation and recovery steps](docs/how-to/install-on-a-mac.md) before switching.

[Documentation](docs/README.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [MIT](LICENSE)
