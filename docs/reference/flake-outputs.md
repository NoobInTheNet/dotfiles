# Flake outputs

The [flake](../../flake.nix) builds for `aarch64-darwin`. In the table, `system` stands for
that platform.

| Output | Value |
| --- | --- |
| `darwinConfigurations.example.system` | Complete system for the example Mac |
| `darwinConfigurations.showcase.system` | [Full synthetic workstation](../../hosts/showcase.nix) for inspection |
| `darwinModules.core` | Home Manager integration and [shared defaults](../../modules/darwin/core.nix) |
| `darwinModules.brave` | [Brave analytics, daily ping and Web Discovery preferences](../how-to/enable-integrations.md#brave) |
| `darwinModules.security` | [Application firewall, stealth mode and Touch ID for sudo](../../modules/darwin/security.nix) |
| `darwinModules.preferences` | [Finder, shared volume and text preferences](../../modules/darwin/preferences.nix) |
| `darwinModules.nix` | [Nix daemon process type, garbage collection and store optimization](../../modules/darwin/nix.nix) |
| `darwinModules.linux-builder` | [Local Linux guest](../../modules/darwin/linux-builder.nix) without nested virtualization |
| `packages.system.vale-staged` | Check the Markdown blobs in the Git index |
| `checks.system` | [Build and source checks](quality-checks.md) |
| `formatter.system` | Formatter for `nix fmt` |
| `devShells.system.default` | Pinned tools for development and Git hooks |
| `apps.system.check` | Full check for a Git checkout |
| `apps.system.prose` | Prose and local link checks |

The core module enables the Nix command interface and flakes. It imports the Home Manager
module for nix-darwin and defaults both `home-manager.useGlobalPkgs` and
`home-manager.useUserPackages` to `true`. When the Linux builder is off, the core stops
activation if the [builder directory](../explanation/trust-and-state.md#linux-builder) exists.

## Home Manager modules

The default imports the first four modules. All modules support standalone Home Manager.
Search needs macOS and inference needs Apple Silicon. Linux coverage for the other modules
ends at evaluation of the activation package.

| Output | Behavior |
| --- | --- |
| `homeModules.shell` | Zsh, prompt, completion, search and file tools |
| `homeModules.git` | Explicit identity, fast-forward pulls and delta diffs |
| `homeModules.direnv` | direnv with Nix integration and no trusted directory prefixes |
| `homeModules.xdg` | XDG base directories without moving existing files |
| `homeModules.default` | Shell, Git, direnv and XDG |
| `homeModules.prose` | [Vale, staged Markdown and optional commit feedback](../how-to/check-prose.md) |
| `homeModules.agents` | [Claude Code, Codex and OpenCode](../how-to/configure-agents.md) |
| `homeModules.ssh-signing` | [SSH signatures and optional hardware keys](../how-to/sign-commits.md) |
| `homeModules.searxng` | [Local search on macOS](../how-to/run-local-services.md) |
| `homeModules.omlx` | [Local inference on Apple Silicon](../how-to/run-local-services.md#inference) |
| `homeModules.toolbox` | [Command-line development tools](../how-to/set-up-development-tools.md) |
| `homeModules.zed-languages` | [Zed with Nix and Biome language servers](../how-to/set-up-development-tools.md#language-servers) |
| `homeModules.home-audit` | [Read-only home directory audit](../how-to/audit-home.md) |
| `homeModules.ghostty` | [Terminal settings](../../modules/home/ghostty.nix) and platform-specific shortcuts |
| `homeModules.zed` | [Editor settings](../../modules/home/zed.nix), Vim shortcuts and formatters |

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

### Ghostty and Zed

Both modules set `package = null`. They manage files under the XDG configuration directory.
The [setup guide](../how-to/enable-integrations.md#ghostty-and-zed) lists the prerequisites.

- Ghostty writes `ghostty/config`. Each surface has a 100 MB scrollback budget. Use
  `Alt-Left` and `Alt-Right` to move by word. On macOS, left Option sends Alt, Command with
  the grave accent key toggles the quick terminal and `Cmd-Shift-S` opens the scrollback in a file.
- Zed writes `zed/settings.json` and `zed/keymap.json`. It uses Vim mode, relative line numbers,
  inlay hints and Git status in tabs. In normal and visual modes, Space starts a shortcut.
  Follow it with `f` for files, `/` for search, `g` for Git or `t` for the terminal.
  Use `r` for references and `i` for the implementation.
  Use `[ h` and `] h` to move between changes.
- Zed invokes the selected Nix package set's `nixfmt` and `rumdl` directly for Nix and Markdown.
