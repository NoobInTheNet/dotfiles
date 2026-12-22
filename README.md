# dotfiles

**An Apple Silicon workstation as nix-darwin and Home Manager modules that you can import one by
one.**

[![License: MPL-2.0](https://img.shields.io/badge/license-MPL--2.0-blue)](LICENSE)
[![CI status](https://github.com/NoobInTheNet/dotfiles/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/NoobInTheNet/dotfiles/actions/workflows/ci.yml)

[Documentation](docs/README.md) ·
[Quickstart](#quickstart) ·
[Contributing](CONTRIBUTING.md) ·
[Security](SECURITY.md)

> [!NOTE]
> This is a personal configuration with one maintainer and no releases. A module can change in any
> commit, so pin a revision in your own lock file and build before you switch.

## What it offers

- **A small base.** The [example host](hosts/example.nix) sets up Zsh, Git, direnv and XDG
  directories.
- **Writing.** [Check staged Markdown](docs/how-to/check-prose.md) even when the working copy has
  changed. Zed, Git and the command line share one Vale policy.
- **Coding agents.** [One set of engineering instructions](config/agents/engineering.md) reaches
  Claude Code, Codex and OpenCode. Each keeps its own [permission settings](modules/home/agents.nix).
- **Local services and security.** Run [search and inference](docs/how-to/run-local-services.md)
  on loopback, [sign with an SSH key](docs/how-to/sign-commits.md) or choose
  [Brave preferences](docs/how-to/enable-integrations.md#brave).
- **Daily development.** Choose [CLI tools and Zed language servers](docs/how-to/set-up-development-tools.md)
  and [review unexpected files](docs/how-to/audit-home.md) without a cleanup script.

The [showcase host](hosts/showcase.nix) combines all of them. Both hosts build with a fictional
account and public inputs.

## Quickstart

On an Apple Silicon Mac with [Nix](https://nix.dev/install-nix) and flakes enabled, build the
example.

```sh
git clone https://github.com/NoobInTheNet/dotfiles.git
cd dotfiles
nix build --no-link --print-out-paths .#darwinConfigurations.example.system
```

The result is a system in the Nix store. This command leaves the running system alone.

> [!WARNING]
> Do not activate either host. Both name a fictional account. The showcase also declares login jobs,
> a synthetic signing key and a placeholder inference executable.

To use the modules on your Mac, [supply your own identity in a private host file](docs/how-to/import-a-module.md)
and [review the activation and recovery steps](docs/how-to/install-on-a-mac.md) before you switch.
You can also [reuse single Home Manager modules](docs/how-to/reuse-home-modules.md) on macOS or
Linux, or [choose integrations](docs/how-to/enable-integrations.md) such as Touch ID, Finder, or a
Linux builder.

## Documentation

[`docs/README.md`](docs/README.md) is the index of tutorials, how-to guides, reference, explanation
and [decision records](docs/decisions/README.md). Start with
[your first build](docs/tutorials/build-your-first-host.md) or
[the showcase](docs/tutorials/explore-the-showcase.md).

## Contributing

Contributions are welcome, including AI-assisted ones that say so. Read
[`CONTRIBUTING.md`](CONTRIBUTING.md) first. Everyone who takes part follows the
[Code of Conduct](CODE_OF_CONDUCT.md).

## Security

Report a vulnerability privately, as [`SECURITY.md`](SECURITY.md) describes. Never open a public
issue for one.

## License

The source is under the [Mozilla Public License 2.0](LICENSE).
[A decision record](docs/decisions/0007-file-level-copyleft.md) explains what that means when you
copy a file. [`REUSE.toml`](REUSE.toml) records the one exception, the text of the Code of Conduct.
