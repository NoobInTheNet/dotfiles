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
