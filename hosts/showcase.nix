# SPDX-License-Identifier: MPL-2.0
{
  config,
  dotfiles,
  pkgs,
  ...
}:
let
  skills = pkgs.fetchFromGitHub {
    owner = "mattpocock";
    repo = "skills";
    rev = "bbadaa631c37af594e5a05c9cefacd9956136b18";
    hash = "sha256-Y+tDX8bKHQ5hGp0R+DSmF2qs8r2tdBg/f4SA9kSeAm4=";
  };
in
{
  imports = with dotfiles.darwinModules; [
    brave
    security
    preferences
    nix
    linux-builder
  ];

  home-manager.users.${config.system.primaryUser} = {
    imports = with dotfiles.homeModules; [
      agents
      ghostty
      home-audit
      omlx
      prose
      searxng
      ssh-signing
      toolbox
      zed-languages
      ./signing.nix
    ];

    dotfiles = {
      agents.extraSkills.diagnosing-bugs = "${skills}/skills/engineering/diagnosing-bugs";
      omlx.executable = "/opt/example/bin/omlx";
      prose.commitMessages = true;
      zed.biomeFormatter = true;
    };
    # Zed downloads these on startup, outside the Nix build.
    programs.zed-editor.extensions = [
      "html"
      "nix"
      "biome"
      "vale"
    ];
  };
}
