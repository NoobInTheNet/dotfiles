# Import the core module

Create a separate directory for your host. Save this as `flake.nix`, replacing
`OWNER/REPOSITORY` with the public repository you reviewed. The second input reuses the
version of nix-darwin that the module was tested with.

```nix
{
  inputs = {
    dotfiles.url = "github:OWNER/REPOSITORY";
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

If the directory is under Git, stage both files in that repository. Resolve the inputs and
build the host.

```sh
nix flake lock
nix build --no-link --print-out-paths .#darwinConfigurations.workstation.system
```

Keep the lock file with your host. Review all three files before
[installing the system](install-on-a-mac.md).
