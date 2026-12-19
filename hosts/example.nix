let
  username = "example";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";
  networking.hostName = "example-mac";
  system.primaryUser = username;
  users.users.${username}.home = "/Users/${username}";

  # These select compatibility defaults for a new installation.
  system.stateVersion = 7;
  home-manager.users.${username}.home.stateVersion = "26.11";
}
