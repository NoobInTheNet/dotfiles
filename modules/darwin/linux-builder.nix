# SPDX-License-Identifier: MPL-2.0
{ lib, ... }:
{
  nix.linux-builder = {
    enable = lib.mkDefault true;
    # A stock guest cannot promise nested virtualization to the scheduler.
    supportedFeatures = lib.mkDefault [
      "benchmark"
      "big-parallel"
    ];
  };
}
