# Set up development tools

## Command-line tools

Import `dotfiles.homeModules.toolbox` for the [default selection](../../modules/home/toolbox.nix).
Use `ast-grep` for structural searches, `hyperfine` for measurements and `nom` to follow Nix
builds. Installing `gh` leaves your Git credential helper alone. Installing `prek` leaves
repository hooks alone.

To replace the selection, pass `pkgs` to your Home Manager module and set the list there.
Use `home.packages` for additions that should survive a change to the defaults.

```nix
{ pkgs, ... }:
{
  dotfiles.toolbox.packages = [ pkgs.ast-grep pkgs.hyperfine ];
  home.packages = [ pkgs.jujutsu ];
}
```

## Language servers

Follow the [Zed setup](enable-integrations.md#ghostty-and-zed). Install the Biome extension
and import `dotfiles.homeModules.zed-languages` in place of `dotfiles.homeModules.zed`.
Open a Nix file and check the language server log for `nixd`. Open a project with a
`biome.json` file to check [Biome](https://biomejs.dev/reference/zed/). Both extensions use
binaries from your Nix package set.

Leave formatter selection to each project if you edit repositories with different conventions.
To prefer Biome for JavaScript, TypeScript, TSX, JSON, JSONC and CSS, set
`dotfiles.zed.biomeFormatter = true;`. This disables Prettier for those languages.
Projects without a Biome configuration may then lack a formatter.
