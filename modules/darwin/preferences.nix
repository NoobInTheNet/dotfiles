# SPDX-License-Identifier: MPL-2.0
{ lib, ... }:
let
  inherit (lib) mkDefault;
in
{
  system.defaults = {
    finder = {
      AppleShowAllFiles = mkDefault true;
      FXPreferredViewStyle = mkDefault "clmv";
      ShowPathbar = mkDefault true;
    };

    NSGlobalDomain = {
      AppleShowAllExtensions = mkDefault true;
      NSAutomaticCapitalizationEnabled = mkDefault true;
      NSAutomaticPeriodSubstitutionEnabled = mkDefault true;
      NSAutomaticDashSubstitutionEnabled = mkDefault false;
      NSAutomaticQuoteSubstitutionEnabled = mkDefault false;
    };

    # Keep Finder metadata off shared and removable volumes.
    CustomUserPreferences."com.apple.desktopservices" = {
      DSDontWriteNetworkStores = mkDefault true;
      DSDontWriteUSBStores = mkDefault true;
    };
  };
}
