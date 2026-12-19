# Import the core module

Create a private directory for your host. Save this as `flake.nix`. The second input follows
the version of nix-darwin that the module was tested with.

```nix
{
  inputs = {
    dotfiles.url = "github:NoobInTheNet/dotfiles";
    nix-darwin.follows = "dotfiles/nix-darwin";
  };

  outputs =
    { dotfiles, nix-darwin, ... }:
    {
      darwinConfigurations.workstation = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit dotfiles; };
        modules = [
          dotfiles.darwinModules.core
          ./host.nix
        ];
      };
    };
}
```

Copy [the example host](../../hosts/example.nix) beside it as `host.nix`. Replace the fictional
name with an existing macOS account's short name. Set the hostname and Git identity. Check the
[host settings](../reference/host-configuration.md) before choosing state versions.

## Choose a profile

For a host with [SSH signing](sign-commits.md), save the following as `host.nix` instead.
Supply your own account, hostname, Git identity and runtime key path. Place the public key
without its comment in `signing.pub` alongside this file. Keep the private key outside the
directory. To omit signing, remove the `ssh-signing` import and the `dotfiles.signing` block.

```nix
{ dotfiles, lib, ... }:
let
  username = "reader";
  home = "/Users/${username}";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  networking.hostName = "workstation";
  system.primaryUser = username;
  users.users.${username}.home = home;
  programs.zsh.enableGlobalCompInit = false;
  system.stateVersion = 7;

  home-manager.users.${username} = {
    imports = with dotfiles.homeModules; [
      default prose agents toolbox home-audit ssh-signing
    ];
    home.stateVersion = "26.11";
    programs.git.settings.user = { name = "Example Developer"; email = "dev@example.org"; };
    dotfiles.signing = {
      handle = "${home}/.ssh/signing";
      publicKey = lib.fileContents ./signing.pub;
    };
  };
}
```

## Build your host

If the directory is under Git, stage both Nix files and any public key in that private
repository. Resolve the inputs and build the host.

```sh
nix flake lock
nix build --no-link --print-out-paths .#darwinConfigurations.workstation.system
```

Keep the lock file with your host. Review the configuration and its inputs before
[installing the system](install-on-a-mac.md).
