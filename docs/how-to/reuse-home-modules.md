# Reuse individual Home Manager modules

In an existing Home Manager flake, add the public repository as an input and include
`dotfiles` in the arguments to `outputs`.

```nix
inputs.dotfiles.url = "github:NoobInTheNet/dotfiles";
```

Add the modules you want to the `modules` list in your `homeManagerConfiguration`.
Keep your account and state version in your existing home configuration.

```nix
modules = [
  ./home.nix
  dotfiles.homeModules.git
  dotfiles.homeModules.shell
];
```

For the base [development profile](../reference/flake-outputs.md#home-manager-modules), use
`dotfiles.homeModules.default` instead of the two individual imports. With the example
Mac, change the imports inside `home-manager.users.${username}` in the host file.
[Ghostty and Zed](enable-integrations.md#ghostty-and-zed) are separate imports.

## Adjust the shell

The profile uses Home Manager defaults that you can override with normal assignments.
For example, to keep a shorter history, turn off suggestions and keep directory changes explicit,
add this to your home configuration.

```nix
programs.zsh = {
  history.size = 20000;
  autosuggestion.enable = false;
  setOptions = [ "NO_AUTO_CD" ];
};
programs.delta.enable = false;
```

Zsh reads the profile's flags first, then your flags. The example Mac leaves completion
initialization to Home Manager. If you omit the shell module, remove the host's
`programs.zsh.enableGlobalCompInit` assignment too.

## Set a Git identity

Set your own values in your home configuration. To keep identities separate across repositories,
omit these global values and configure each checkout locally.

```nix
programs.git.settings.user = {
  name = "Example Developer";
  email = "developer@example.com";
};
```

To sign commits, [configure an SSH identity](sign-commits.md) in the same profile.

## Verify the profile

For standalone Home Manager, replace `NAME` with your configuration name and build the result.

```sh
nix build --no-link --print-out-paths .#homeConfigurations.NAME.activationPackage
```

If you selected direnv, review each project's `.envrc` before running `direnv allow`.
Review any scripts the file loads as well.
