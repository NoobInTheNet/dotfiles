# SPDX-License-Identifier: MPL-2.0
{ config, lib, ... }:
let
  inherit (lib) mkDefault;
  inherit (config.programs) bat fd;
  files = "fd --type f --hidden --exclude .git";
in
{
  programs = {
    zsh = {
      enable = mkDefault true;
      dotDir = mkDefault "${config.xdg.configHome}/zsh";
      completionInit = mkDefault (builtins.readFile ./completion.zsh);
      historySubstringSearch.enable = mkDefault true;
      autosuggestion.enable = mkDefault true;

      # Home Manager adds its history flags at normal priority. Keep them and let later flags win.
      setOptions = lib.mkBefore [
        "AUTO_CD"
        "AUTO_PUSHD"
        "PUSHD_IGNORE_DUPS"
        "PUSHD_SILENT"
        "EXTENDED_GLOB"
        "NUMERIC_GLOB_SORT"
        "NO_CASE_GLOB"
        "COMPLETE_IN_WORD"
        "ALWAYS_TO_END"
        "INTERACTIVE_COMMENTS"
        "NO_BEEP"
        "HIST_REDUCE_BLANKS"
        "HIST_VERIFY"
      ];

      history = {
        path = mkDefault "${config.xdg.stateHome}/zsh/history";
        size = mkDefault 200000;
        share = mkDefault true;
        ignoreSpace = mkDefault true;
        ignoreAllDups = mkDefault true;
        findNoDups = mkDefault true;
        expireDuplicatesFirst = mkDefault true;
        extended = mkDefault true;
      };

      syntaxHighlighting = {
        enable = mkDefault true;
        # Catppuccin Mocha keeps executable names distinct from paths and quoted text.
        styles = lib.mapAttrs (_: mkDefault) {
          command = "fg=#a6e3a1";
          builtin = "fg=#a6e3a1";
          function = "fg=#a6e3a1";
          alias = "fg=#a6e3a1";
          unknown-token = "fg=#f38ba8,bold";
          path = "fg=#89b4fa,underline";
          single-quoted-argument = "fg=#f9e2af";
          double-quoted-argument = "fg=#f9e2af";
          comment = "fg=#7f849c";
        };
      };

      shellAliases = {
        g = mkDefault "git";
        gs = mkDefault "git status --short --branch";
        gl = mkDefault "git log --oneline --graph --decorate -20";
        nix = mkDefault "noglob nix";
        nix-shell = mkDefault "noglob nix-shell";
      };
    };

    fzf = {
      enable = mkDefault true;
      defaultOptions = mkDefault [
        "--height=45%"
        "--layout=reverse"
        "--border"
        "--info=inline"
      ];
      defaultCommand = lib.mkIf fd.enable (mkDefault files);
      fileWidget = {
        command = mkDefault config.programs.fzf.defaultCommand;
        options = lib.mkIf bat.enable (mkDefault [
          "--preview 'bat --color=always --style=numbers --line-range=:300 -- {}'"
          "--bind 'ctrl-/:toggle-preview'"
        ]);
      };
      changeDirWidget.command = lib.mkIf fd.enable (mkDefault "fd --type d --hidden --exclude .git");
    };

    starship = {
      enable = mkDefault true;
      settings = {
        add_newline = mkDefault false;
        directory.truncation_length = mkDefault 4;
        git_status.stashed = mkDefault "";
        cmd_duration.min_time = mkDefault 3000;
      };
    };

    eza = {
      enable = mkDefault true;
      git = mkDefault true;
      icons = mkDefault "auto";
      extraOptions = mkDefault [ "--group-directories-first" ];
    };

    bat = {
      enable = mkDefault true;
      config.theme = mkDefault "Catppuccin Mocha";
    };
    ripgrep = {
      enable = mkDefault true;
      arguments = mkDefault [ "--smart-case" ];
    };
    fd.enable = mkDefault true;
    jq.enable = mkDefault true;
  };
}
