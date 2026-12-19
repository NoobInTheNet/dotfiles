# Recover a previous generation

If a switch changed an existing installation unexpectedly, list the retained generations.

```sh
darwin-rebuild --list-generations
```

Check the target generation's builder settings before rolling back. An older generation may
[remove existing builder data](../explanation/trust-and-state.md#linux-builder) during activation.

To return to the preceding generation, run

```sh
sudo darwin-rebuild --rollback
```

Open a new shell and verify the affected program or setting. Review changes to your host
and lock file before the next switch. Restore any affected user data from your backup.

A first installation or [garbage collection](enable-integrations.md#nix-maintenance) can leave
no previous generation. Use the backup and
the activation error to recover the affected files.
