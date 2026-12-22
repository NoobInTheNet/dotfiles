# SPDX-License-Identifier: MPL-2.0
{ lib, ... }:
let
  inherit (lib) mkDefault;
in
{
  nix = {
    daemonProcessType = mkDefault "Standard";

    gc = {
      automatic = mkDefault true;
      interval = mkDefault [
        {
          Hour = 5;
          Minute = 30;
        }
      ];
      options = mkDefault "--delete-older-than 14d";
    };

    # Schedule deduplication separately from store writes and after the collection window.
    optimise = {
      automatic = mkDefault true;
      interval = mkDefault [
        {
          Hour = 6;
          Minute = 0;
        }
      ];
    };
  };
}
