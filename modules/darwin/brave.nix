# SPDX-License-Identifier: MPL-2.0
{ lib, ... }:
{
  # User preferences can yield to a managed policy.
  system.defaults.CustomUserPreferences."com.brave.Browser" = {
    BraveP3AEnabled = lib.mkDefault false;
    BraveStatsPingEnabled = lib.mkDefault false;
    BraveWebDiscoveryEnabled = lib.mkDefault false;
  };
}
