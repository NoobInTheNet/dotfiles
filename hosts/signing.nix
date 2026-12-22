# SPDX-License-Identifier: MPL-2.0
{ config, lib, ... }:
{
  # An all-zero public payload exercises the file format. No signing identity exists.
  dotfiles.signing = {
    handle = "${config.home.homeDirectory}/.ssh/example";
    publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAI" + lib.concatStrings (lib.replicate 43 "A");
  };
}
