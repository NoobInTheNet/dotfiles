# Explore the showcase

Start in the checkout after [building the example](build-your-first-host.md). You will follow
one preference from a host file to the editor configuration that Home Manager generates.

## Find the formatter

Open [the showcase](../../hosts/showcase.nix). Look for `zed-languages` and
`biomeFormatter`. The first loads [the module](../../modules/home/zed-languages.nix).
The second chooses Biome for a set of languages. Ask Nix which formatter handles TypeScript.

```sh
profile=darwinConfigurations.showcase.config.home-manager.users.example
settings="$profile.programs.zed-editor.userSettings"
nix eval --raw ".#$settings.languages.TypeScript.formatter.language_server.name"
```

You should see `biome`. The minimal example has no Zed configuration.

## Locate the executable

Build the larger system. The first run may download a Linux guest and the pinned debugging skill.
Inspect the generated settings without starting Zed.

```sh
nix build --no-link .#darwinConfigurations.showcase.system
home=$(nix build --no-link --print-out-paths ".#$profile.home.activationPackage")
grep -o '/nix/store/[^"]*/bin/biome' "$home/home-files/.config/zed/settings.json"
```

The path ends in `/bin/biome`. A GUI launch can find that same binary even when it inherits
a different search path from your shell. Leave the system in the store and use
[your own host file](../how-to/import-a-module.md) to select the modules you want.
