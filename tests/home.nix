# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  inherit (self.inputs) home-manager nixpkgs;
  evaluate =
    system:
    let
      packages = nixpkgs.legacyPackages.${system};
      username = "reader";
      root = if packages.stdenv.hostPlatform.isDarwin then "/Users" else "/home";
      profile = home-manager.lib.homeManagerConfiguration {
        pkgs = packages;
        modules = [
          self.homeModules.default
          self.homeModules.prose
          self.homeModules.agents
          self.homeModules.toolbox
          self.homeModules.zed-languages
          self.homeModules.home-audit
          self.homeModules.ghostty
          {
            home = {
              inherit username;
              homeDirectory = "${root}/${username}";
              stateVersion = "26.11";
            };
          }
        ];
      };
      signed = home-manager.lib.homeManagerConfiguration {
        pkgs = packages;
        modules = [
          self.homeModules.ssh-signing
          ../hosts/signing.nix
          {
            home = {
              inherit username;
              homeDirectory = "${root}/${username}";
              stateVersion = "26.11";
            };
            programs.git.settings.user.email = "reader@example.org";
          }
        ];
      };
      inherit (profile.config.programs)
        git
        direnv
        ghostty
        zed-editor
        ;
    in
    assert git.enable && direnv.enable && direnv.nix-direnv.enable;
    assert profile.config.xdg.enable && profile.config.programs.zsh.enable;
    assert !(git.settings.user ? name || git.settings.user ? email);
    assert git.signing.key == null;
    assert (direnv.config.whitelist or { }) == { };
    assert ghostty.enable && ghostty.package == null;
    assert zed-editor.enable && zed-editor.package == null;
    assert
      zed-editor.userSettings.languages.Nix.language_servers == [
        "nixd"
        "!nil"
      ];
    assert !(zed-editor.userSettings.languages.TypeScript ? formatter);
    assert (ghostty.settings ? macos-titlebar-style) == packages.stdenv.hostPlatform.isDarwin;
    assert signed.config.programs.git.signing.format == "ssh";
    [
      profile.activationPackage.drvPath
      signed.activationPackage.drvPath
    ];

  systems = [
    "aarch64-darwin"
    "aarch64-linux"
    "x86_64-linux"
  ];
  inherit (self.darwinConfigurations.example) config;
  user = config.home-manager.users.${config.system.primaryUser};
  showcase = self.darwinConfigurations.showcase.config;
  full = showcase.home-manager.users.${showcase.system.primaryUser};
  completion = pkgs.writeText "completion.zsh" user.programs.zsh.completionInit;
in
assert !user.programs.ghostty.enable && !user.programs.zed-editor.enable;
assert !user.programs.codex.enable && user.programs.git.signing.key == null;
assert !(user.launchd.agents ? searxng || user.launchd.agents ? omlx);
# Force standalone evaluation without depending on Linux store outputs.
builtins.deepSeq (map evaluate systems) (
  pkgs.runCommandLocal "home"
    {
      nativeBuildInputs = [
        pkgs.jq
        pkgs.zsh
        pkgs.gitMinimal
      ];
    }
    ''
      settings=${full.home.activationPackage}/home-files/.config/zed/settings.json
      jq -e '.languages.TypeScript.formatter.language_server.name == "biome" and
             .lsp.vale.initialization_options.syncOnStartup == false' "$settings"
      for server in biome nixd vale; do
        test -x "$(jq -r --arg name "$server" '.lsp[$name].binary.path' "$settings")"
      done
      cd ${user.home.activationPackage}/home-files
      zsh -fn .config/zsh/.zshrc
      email=$(git config --file .config/git/config --get user.email)
      test "$email" = ${pkgs.lib.escapeShellArg user.programs.git.settings.user.email}
      export HOME="$TMPDIR"
      export XDG_CACHE_HOME="$HOME/cache"
      dump="$XDG_CACHE_HOME/zsh/zcompdump-$(zsh -fc 'print $ZSH_VERSION')"
      zsh -f ${completion}
      test -s "$dump"
      echo '# cached' >> "$dump"
      zsh -f ${completion}
      grep -qx '# cached' "$dump"
      touch -t 200001010000 "$dump"
      zsh -f ${completion}
      test -s "$dump"
      if grep -qx '# cached' "$dump"; then
        echo "Zsh reused an expired completion cache" >&2
        exit 1
      fi
      touch "$out"
    ''
)
