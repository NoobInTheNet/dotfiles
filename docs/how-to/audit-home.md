# Audit your home directory

Import `dotfiles.homeModules.home-audit` and run `home-audit` as your own user. Keep the report
private. File names alone can reveal accounts and projects.

The command lists direct entries under your home directory, `.local/bin` and each configured
XDG base directory for configuration, cache, data and state inside your home. On macOS it also
checks `Library/LaunchAgents`. It skips linked directories and ignores missing directories.
Home Manager targets and their parent entries count as known. The command reads names only.
It never moves or deletes files.

For each unknown entry, identify the program that created it. Prefer its own XDG setting if
it has one. List deliberate exceptions by exact path relative to home. Use `review` to keep
an entry visible while you decide what to do. Replace this example with your own choices.

```nix
dotfiles.audit = {
  allow = [ "Documents" ".config/gh" ];
  review = [ ".cache/old-tool" ];
};
```

Run `home-audit --strict` to return status 1 for unknown entries or skipped directories.
Entries marked for review alone return status 0. The output uses Bash quoting for unusual
names. Never execute it as a script.
