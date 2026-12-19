# Recover a previous generation

If a switch changed an existing installation unexpectedly, list the retained generations.

```sh
darwin-rebuild --list-generations
```

To return to the preceding generation, run

```sh
sudo darwin-rebuild --rollback
```

Open a new shell and verify the affected program or setting. Review changes to your host
and lock file before the next switch. Restore any affected user data from your backup.

If this was the first installation, there may be no previous generation. Use the backup and
the activation error to recover the affected files.
