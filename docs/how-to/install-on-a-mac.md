# Install on a Mac

Start with [your own host flake](import-a-module.md) on an Apple Silicon Mac with a working
multi-user Nix installation. These steps assume your output is named `workstation` and that
nix-darwin can manage Nix. Stop if another tool must retain control of the daemon.

1. Back up the Mac and any files that Home Manager will manage. Check the selected account
   against `id -un` and confirm its home directory. Review the hostname and both state versions.
   If a Linux builder already exists, [review its state](enable-integrations.md#linux-builder)
   before switching.

2. Build from the host directory as your usual user. Inspect the activation script and the
   package list. Resolve unexpected changes before continuing.

   ```sh
   system=$(nix build --no-write-lock-file --no-link --print-out-paths \
     .#darwinConfigurations.workstation.system)
   less "$system/activate"
   ls "$system/sw/bin"
   ```

3. When you are ready to change the Mac, use the rebuild tool from the system you just built.
   Run this from the same directory with no intervening edits.

   ```sh
   sudo "$system/sw/bin/darwin-rebuild" switch --flake .#workstation --no-write-lock-file
   ```

4. Open a new shell. Check `darwin-version` and the files you expected Home Manager to create.
   If activation fails, read the first error before retrying. Keep any conflicting files until
   you know which copy to preserve.

For an existing installation, see [recovery](maintain-and-roll-back.md).
