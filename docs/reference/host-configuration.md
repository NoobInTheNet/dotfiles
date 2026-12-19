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

## Optional user settings

Importing a [Home Manager module](flake-outputs.md#home-manager-modules) makes its options
available under `home-manager.users.<name>`. Omit the import to leave that feature out.

| Setting | Value |
| --- | --- |
| `dotfiles.prose.commitMessages` | Boolean for advisory Git diagnostics |
| `dotfiles.agents.extraSkills` | Attribute set of skill names and source directories |
| `dotfiles.signing.handle` | Required absolute runtime path as a string |
| `dotfiles.signing.publicKey` | Required SSH algorithm and public payload without a comment |
| `dotfiles.signing.provider` | Absolute runtime path on macOS, or null |
| `dotfiles.searxng.port` | Local search port |
| `dotfiles.omlx.executable` | Required absolute runtime path as a string |
| `dotfiles.omlx.port` | Local inference port |
| `dotfiles.toolbox.packages` | List of packages that replaces the selection |
| `dotfiles.zed.biomeFormatter` | Boolean for formatting supported web languages |
| `dotfiles.audit.allow` | List of exact home-relative entries to omit |
| `dotfiles.audit.review` | List of exact home-relative entries to report |

Runtime paths refer to files on the destination Mac or Linux machine. Nix path literals and
strings with store references fail validation. The two services need distinct, available ports.
