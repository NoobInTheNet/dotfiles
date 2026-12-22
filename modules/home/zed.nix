# SPDX-License-Identifier: MPL-2.0
{ lib, pkgs, ... }:
let
  inherit (lib) mkDefault;
in
{
  programs.zed-editor = {
    enable = mkDefault true;
    package = mkDefault null;
    mutableUserSettings = mkDefault false;
    mutableUserKeymaps = mkDefault false;

    userSettings = {
      cli_default_open_behavior = mkDefault "new_window";
      git.inline_blame.delay_ms = mkDefault 600;
      git_panel.tree_view = mkDefault true;
      telemetry.metrics = mkDefault false;
      theme = {
        mode = mkDefault "system";
        light = mkDefault "Catppuccin Latte";
        dark = mkDefault "Catppuccin Mocha";
      };

      buffer_font_family = mkDefault "JetBrainsMono Nerd Font";
      buffer_font_features.calt = mkDefault false;
      buffer_line_height.custom = mkDefault 1.6;
      cursor_blink = mkDefault false;
      indent_guides.coloring = mkDefault "indent_aware";
      tabs = {
        # Zed draws the diagnostic marker on the file icon.
        file_icons = mkDefault true;
        git_status = mkDefault true;
        show_diagnostics = mkDefault "errors";
      };
      use_smartcase_search = mkDefault true;
      seed_search_query_from_cursor = mkDefault "selection";
      inlay_hints.enabled = mkDefault true;

      vim_mode = mkDefault true;
      relative_line_numbers = mkDefault "enabled";
      vim = {
        # Reserve the system clipboard for explicit register operations.
        use_system_clipboard = mkDefault "never";
        use_smartcase_find = mkDefault true;
        highlight_on_yank_duration = mkDefault 150;
      };

      terminal = {
        font_family = mkDefault "JetBrainsMono Nerd Font";
        font_size = mkDefault 14;
        max_scroll_history_lines = mkDefault 100000;
        blinking = mkDefault "off";
      };

      # A GUI launch can have a different PATH from an interactive shell.
      languages = {
        Nix = {
          tab_size = mkDefault 2;
          formatter.external = {
            command = mkDefault (lib.getExe pkgs.nixfmt);
            arguments = mkDefault [ "-" ];
          };
        };
        Markdown = {
          soft_wrap = mkDefault "none";
          formatter.external = {
            command = mkDefault (lib.getExe pkgs.rumdl);
            arguments = mkDefault [
              "fmt"
              "--stdin"
              "--stdin-filename"
              "{buffer_path}"
            ];
          };
        };
        "Git Commit".soft_wrap = mkDefault "none";
        "Plain Text".soft_wrap = mkDefault "none";
      };
    };

    userKeymaps = mkDefault [
      {
        # Keep space as a motion after an operator and leave Helix bindings alone.
        context = "vim_mode == normal || vim_mode == visual";
        bindings = {
          "space f" = "file_finder::Toggle";
          "space /" = "pane::DeploySearch";
          "space e" = "project_panel::ToggleFocus";
          "space g" = "git_panel::ToggleFocus";
          "space t" = "terminal_panel::ToggleFocus";
          "space o" = "outline_panel::ToggleFocus";
          "space r" = "editor::FindAllReferences";
          "space i" = "editor::GoToImplementation";
          "space d" = "diagnostics::Deploy";
          "space c" = "task::Spawn";
          "] h" = "editor::GoToHunk";
          "[ h" = "editor::GoToPreviousHunk";
        };
      }
    ];
  };
}
