# SPDX-License-Identifier: MPL-2.0
{ lib, pkgs, ... }:
let
  inherit (lib) mkDefault;
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
in
{
  programs.ghostty = {
    enable = mkDefault true;
    package = mkDefault null;
    # Home Manager needs a packaged executable to start the Linux user service.
    systemd.enable = mkDefault false;

    settings = {
      theme = mkDefault "dark:Catppuccin Mocha,light:Catppuccin Latte";
      font-family = mkDefault "JetBrainsMono Nerd Font";
      font-size = mkDefault 14;
      adjust-cell-height = mkDefault "12%";
      # Keep adjacent operators legible as separate characters during review.
      font-feature = mkDefault [
        "-calt"
        "-liga"
      ];

      window-padding-x = mkDefault 10;
      window-padding-y = mkDefault "8,4";
      window-padding-balance = mkDefault true;
      resize-overlay = mkDefault "never";
      unfocused-split-opacity = mkDefault 0.88;
      cursor-style-blink = mkDefault false;
      mouse-hide-while-typing = mkDefault true;
      # Ghostty measures the scrollback budget in bytes per surface.
      scrollback-limit = mkDefault 100000000;

      keybind = mkDefault (
        [
          "alt+left=text:\\x1bb"
          "alt+right=text:\\x1bf"
          "alt+backspace=text:\\x17"
        ]
        ++ lib.optionals isDarwin [
          "global:cmd+backquote=toggle_quick_terminal"
          "cmd+shift+s=write_scrollback_file:open"
        ]
      );
    }
    // lib.optionalAttrs isDarwin {
      font-thicken = mkDefault true;
      macos-option-as-alt = mkDefault "left";
      macos-titlebar-style = mkDefault "tabs";
      # Keep fullscreen windows in the current Space.
      macos-non-native-fullscreen = mkDefault "visible-menu";
      window-save-state = mkDefault "always";
    };
  };
}
