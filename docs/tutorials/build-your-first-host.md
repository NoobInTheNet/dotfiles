# Build your first host

You will trace a fictional account from a Nix expression to a built macOS system without
installing it. Start in the repository root on an Apple Silicon Mac with Git and
[Nix](https://nix.dev/install-nix) installed.
If flakes are disabled, add `--extra-experimental-features "nix-command flakes"` immediately
after `nix` in each command.

## Find the account

Open [the example](../../hosts/example.nix). The same name selects the primary user and the
Home Manager profile. Ask Nix for the evaluated name.

```sh
nix eval --raw .#darwinConfigurations.example.config.system.primaryUser
```

You should see `example`. You do not need an account with that name.

## Inspect the system

Build the system and save its path in a shell variable. The first run may download packages.

```sh
system=$(nix build --no-link --print-out-paths .#darwinConfigurations.example.system)
ls "$system"
```

Find `sw` and `activate` in the listing. The former contains the system profile. The latter is
the script that would change the Mac. Leave it untouched. You have built a system without
switching to it.
