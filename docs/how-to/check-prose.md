# Check prose before committing

Import `dotfiles.homeModules.prose` in your Home Manager profile. For a draft outside a project,
run `vale --no-global --config="${XDG_CONFIG_HOME:-$HOME/.config}/vale/global.ini" draft.md`.
Run plain `vale` in a project to use its own rules.

Stage your changes and run `vale-staged` from anywhere in the repository. It checks each complete
staged Markdown document against the workstation rules. It skips deleted files and links.
Exit status 1 reports findings and 2 reports a tool failure. An empty index change passes.

To try the command from this checkout, run `nix run .#vale-staged`.

With Git 2.56 and Home Manager's Git module, set `dotfiles.prose.commitMessages = true` for
advisory feedback on commit messages. Repository hooks still decide whether the commit passes.

For editor diagnostics, enable `programs.zed-editor` and install the Vale extension. The profile
points Zed to both binaries and the same rules. To follow a project's rules instead, set
`lsp.vale.initialization_options.configPath` to an empty string in its Zed settings.
