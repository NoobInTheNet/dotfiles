# Choose workstation integrations

Start from [your host flake](import-a-module.md). Add the imports you want at the top level
of `host.nix`, alongside `system.primaryUser`. Leave out any module whose settings you already
manage elsewhere.

```nix
imports = [
  dotfiles.darwinModules.security
  dotfiles.darwinModules.preferences
  dotfiles.darwinModules.nix
];
```

## Security and Finder

Check inbound services before enabling the application firewall and stealth mode.
The security module also enables Touch ID for `sudo`, including inside terminal multiplexers.
To keep just the firewall settings, set `security.pam.services.sudo_local.touchIdAuth = false;`.
Session reattachment follows that setting.

The preferences module shows hidden files, extensions and paths in Finder and selects column
view. It asks Finder to skip `.DS_Store` files on network and USB volumes. It enables automatic
capitalization and periods and turns off smart quotes and dashes. Override individual settings
in your host, for example with `system.defaults.finder.AppleShowAllFiles = false;`.

## Nix maintenance

Import `darwinModules.nix` only if nix-darwin manages the daemon. The module sets its process
type to `Standard` and schedules daily garbage collection at 05:30 and store optimization at
06:00 local time. Collection can delete generations older than 14 days. Check your rollback
needs first. Set `nix.gc.options = "--delete-older-than 30d";` to extend the window, or
`nix.gc.automatic = false;` to keep collection manual.

## Linux builder

Add `dotfiles.darwinModules.linux-builder` to the same list for a local Linux virtual machine.
Keep port `31022` local. Do not expose the guest over the network. Review the
[host key and storage risks](../explanation/trust-and-state.md#linux-builder) first.

Start with the stock guest. Customizing its image can require a working Linux builder to build
the replacement. The module leaves nested virtualization out of the advertised capabilities.

Before disabling an existing builder, stop the guest and back up its working directory
(`/var/lib/linux-builder` by default). Move the directory aside before switching. If the
core module refuses activation, inspect the directory and preserve any data you need.
Do not reuse a directory containing unrelated files.

## Homebrew and SSH

Use the upstream options directly. For an existing Homebrew installation, set
`homebrew.enable = true;` at the system level and declare packages in `homebrew.brews` or
`homebrew.casks`. Leave `homebrew.onActivation.cleanup` at its default of `"none"`.

For SSH, add the following inside `home-manager.users.${username}`. Keep host entries in your
own flake and private keys outside the store.

```nix
programs.ssh = {
  enable = true;
  enableDefaultConfig = false;
};
```

## Brave

Install the stable browser separately. Review the [three preferences](../../modules/darwin/brave.nix)
and record any previous values before adding `dotfiles.darwinModules.brave`. The module asks
Brave to turn off product analytics, the daily usage ping and the Web Discovery Project.
It writes user defaults without editing browser profiles.

Restart Brave after activation. Open `brave://policy` and check the values and status against
[Brave's policy guide](https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy).
Managed policy can override these preferences. Check the browser settings if a key has no effect.

Removing the import stops future writes. Restore any previous values yourself. For a key that
was absent, quit Brave and delete just that key, for example with
`defaults delete com.brave.Browser BraveStatsPingEnabled`.

## Ghostty and Zed

Install the apps you want separately. Install JetBrainsMono Nerd Font or change the font
settings. For Zed, install the Catppuccin theme and Nix language extensions. Back up any
[existing configuration files](../reference/flake-outputs.md#ghostty-and-zed) and move them
aside before activation. Home Manager will manage the Zed settings and keymap as read-only
files, so make further changes in your flake.

In `home-manager.users.${username}`, replace the existing imports with your selection.
For [standalone Home Manager](reuse-home-modules.md), add these imports to the flake's
`modules` list and put the `programs` settings in `home.nix`.

```nix
imports = [
  dotfiles.homeModules.default
  dotfiles.homeModules.ghostty
  dotfiles.homeModules.zed
];

programs.ghostty.settings.font-size = 16;
programs.zed-editor.userSettings.tabs.git_status = false;
```

## Verify the selection

Build the system and inspect it before [switching](install-on-a-mac.md).

```sh
nix build --no-link --no-write-lock-file .#darwinConfigurations.workstation.system
```
