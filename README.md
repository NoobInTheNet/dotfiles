# dotfiles

I use nix-darwin and Home Manager to describe an Apple Silicon workstation. The
[example](hosts/example.nix) starts with Zsh, Git, direnv and XDG directories.
The [showcase](hosts/showcase.nix) adds the tools I use for writing, coding and running
services locally. Both build with a fictional account and public inputs.

## Explore the toolbox

- **Writing.** [Check staged Markdown](docs/how-to/check-prose.md) even when the working
  copy has changed. Zed, Git and the command line share one Vale policy.
- **Coding agents.** [One set of engineering instructions](config/agents/engineering.md)
  reaches Claude Code, Codex and OpenCode. Each keeps its own
  [permission settings](modules/home/agents.nix).
- **Local services and security.** Run [search and inference](docs/how-to/run-local-services.md)
  on loopback, [sign with an SSH key](docs/how-to/sign-commits.md) or choose
  [Brave preferences](docs/how-to/enable-integrations.md#brave).
- **Daily development.** Choose [CLI tools and Zed language servers](docs/how-to/set-up-development-tools.md)
  and [review unexpected files](docs/how-to/audit-home.md) without a cleanup script.

## Build the example

From a checkout on an Apple Silicon Mac with Nix and flakes enabled, run

```sh
nix build --no-link --print-out-paths .#darwinConfigurations.example.system
```

The result is a system in the Nix store. This command leaves the running system alone.
[Inspect the showcase](docs/tutorials/explore-the-showcase.md) to see how the modules fit together.
**Do not activate either host.** Both name a fictional account. The showcase also declares
login jobs, a synthetic signing key and a placeholder inference executable.

## Use it on your Mac

- [Walk through the first build](docs/tutorials/build-your-first-host.md) and inspect the result.
- [Choose modules and supply your own identity](docs/how-to/import-a-module.md) in one host file.
- [Reuse individual Home Manager modules](docs/how-to/reuse-home-modules.md) on macOS or Linux.
- [Choose optional integrations](docs/how-to/enable-integrations.md) for Touch ID, Finder,
  Nix maintenance, a Linux builder, Ghostty or Zed.
- [Review the activation and recovery steps](docs/how-to/install-on-a-mac.md) before switching.

[Documentation](docs/README.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [MPL-2.0](LICENSE)
