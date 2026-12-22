# SPDX-License-Identifier: MPL-2.0
{ config, lib, ... }:
{
  networking.applicationFirewall = {
    enable = lib.mkDefault true;
    enableStealthMode = lib.mkDefault true;
  };

  security.pam.services.sudo_local = {
    touchIdAuth = lib.mkDefault true;
    # A multiplexer can put sudo outside the login session that owns Touch ID.
    reattach = lib.mkDefault config.security.pam.services.sudo_local.touchIdAuth;
  };
}
