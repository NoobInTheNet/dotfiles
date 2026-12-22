# SPDX-License-Identifier: MPL-2.0
{ dotfiles, lib, ... }:
let
  username = "example";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  networking.hostName = "example-mac";
  system.primaryUser = username;
  users.users.${username}.home = "/Users/${username}";

  # Home Manager initializes completion after collecting the user's search paths.
  programs.zsh.enableGlobalCompInit = lib.mkDefault false;

  system.stateVersion = 7;
  home-manager.users.${username} = {
    imports = [ dotfiles.homeModules.default ];
    home.stateVersion = "26.11";
    programs.git.settings.user = {
      name = "Example Developer";
      email = "developer@example.com";
    };
  };
}
