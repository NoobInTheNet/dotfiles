# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) getExe mkDefault mkIf;
  staged = pkgs.callPackage ../../pkgs/vale-staged/package.nix { };
  policy = "${staged.policy}/.vale.ini";
  message = pkgs.writeShellApplication {
    name = "review-commit-message";
    runtimeInputs = [
      pkgs.gitMinimal
      pkgs.vale
    ];
    text = ''
      if ! git stripspace --strip-comments < "$1" |
        vale --no-global --config=${policy} --ext=.md --path=COMMIT_EDITMSG.md --output=line; then
        echo "Review the commit message diagnostics above." >&2
      fi
    '';
  };
in
{
  options.dotfiles.prose.commitMessages = lib.mkEnableOption "advisory Vale diagnostics in Git's commit-msg event";

  config = {
    home.packages = [
      pkgs.vale
      pkgs.vale-ls
      staged
    ];
    # Use an explicit filename so other repositories keep their own rules.
    xdg.configFile."vale/global.ini".source = policy;
    xdg.configFile."vale/.vale".source = "${staged.policy}/.vale";
    programs.git.settings.hook.prose = mkIf config.dotfiles.prose.commitMessages {
      event = "commit-msg";
      command = getExe message;
    };
    programs.zed-editor.userSettings.lsp.vale = mkIf config.programs.zed-editor.enable {
      binary.path = mkDefault (getExe pkgs.vale-ls);
      initialization_options = {
        configPath = mkDefault policy;
        valeBinaryPath = mkDefault (getExe pkgs.vale);
        noGlobal = mkDefault true;
        installVale = mkDefault false;
        syncOnStartup = mkDefault false;
      };
    };
  };
}
