# Flake outputs

The [flake](../../flake.nix) builds for `aarch64-darwin`. In the table, `system` stands for
that platform.

| Output | Value |
| --- | --- |
| `darwinConfigurations.example.system` | Complete system for the example Mac |
| `darwinModules.core` | Home Manager integration and [shared defaults](../../modules/darwin/core.nix) |
| `checks.system` | [Build and source checks](quality-checks.md) |
| `formatter.system` | Formatter for `nix fmt` |
| `devShells.system.default` | Pinned tools for development and Git hooks |
| `apps.system.check` | Full check for a Git checkout |
| `apps.system.prose` | Prose and local link checks |

The core module enables the Nix command interface and flakes. It imports the Home Manager
module for nix-darwin and defaults both `home-manager.useGlobalPkgs` and
`home-manager.useUserPackages` to `true`.

## Home Manager modules

Each module works with standalone Home Manager. The default imports all four. Linux coverage
ends at evaluation of the activation package.

| Output | Behavior |
| --- | --- |
| `homeModules.shell` | Zsh, prompt, completion, search and file tools |
| `homeModules.git` | Explicit identity, fast-forward pulls and delta diffs |
| `homeModules.direnv` | direnv with Nix integration and no trusted directory prefixes |
| `homeModules.xdg` | XDG base directories without moving existing files |
| `homeModules.default` | The complete development profile |

### Shell

The [shell module](../../modules/home/shell.nix) keeps Zsh startup files in the XDG configuration
directory and up to 200,000 history entries in XDG state. Sessions share history. A leading
space excludes a command from saved history. Keep secrets out of command lines.

The [completion cache](../../modules/home/completion.zsh) is specific to the Zsh version.
Zsh checks completion directories at startup and rebuilds the cache after 24 hours.

- The arrow keys search history by substring. `Ctrl-R` opens fuzzy history search.
- `Ctrl-T` finds files and `Alt-C` finds directories using `fd`, including hidden entries outside
  `.git`. The file picker previews up to 300 lines with `bat`. `Ctrl-/` toggles the preview.
- `starship` renders the prompt. `eza` adds Git status to file listings. `rg` uses smart case.
  `jq` handles JSON.

### Git

The [Git module](../../modules/home/git.nix) ignores `.direnv/`, uses `zdiff3` conflict markers
and sets an upstream on the first default push. The delta pager supports navigation between
files. Git requires an explicit identity. The module supplies no credentials or signing key.

With an implicit `--force-with-lease`, `push.useForceIfIncludes` also checks the branch's
reflog for the remote tip. A background fetch alone cannot satisfy that extra check.
It does not protect a plain `--force` push.
