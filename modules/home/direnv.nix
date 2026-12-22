# SPDX-License-Identifier: MPL-2.0
{ lib, ... }:
{
  programs.direnv = {
    enable = lib.mkDefault true;
    nix-direnv.enable = lib.mkDefault true;
  };
}
