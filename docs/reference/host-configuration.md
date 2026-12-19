# Host settings

[The example host](../../hosts/example.nix) owns the following values.

| Setting | Meaning |
| --- | --- |
| `username` | Short name of an existing local account |
| `nixpkgs.hostPlatform` | Target platform for the build |
| `networking.hostName` | System hostname and default local hostname |
| `system.primaryUser` | Account for user preferences managed by nix-darwin |
| `users.users.<name>.home` | Home directory inherited by Home Manager |
| `system.stateVersion` | Compatibility level for nix-darwin |
| `home-manager.users.<name>.home.stateVersion` | Compatibility level for user files |

Inside `home-manager.users.<name>`, `imports` selects the Home Manager modules.
`programs.git.settings.user` supplies the author's name and email. The example leaves signing
unconfigured. At the system level, `programs.zsh.enableGlobalCompInit = false` gives Home Manager
sole responsibility for initializing completion.

The example derives the home directory from the short name under `/Users`. Accounts with
another location need an explicit path. The example's state versions apply to a new setup.
Existing installations retain their own values across routine upgrades.
