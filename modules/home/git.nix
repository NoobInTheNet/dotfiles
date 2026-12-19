{ lib, ... }:
let
  inherit (lib) mkDefault;
in
{
  programs = {
    git = {
      enable = mkDefault true;
      ignores = mkDefault [ ".direnv/" ];
      settings = {
        user.useConfigOnly = mkDefault true;
        init.defaultBranch = mkDefault "main";
        merge.conflictStyle = mkDefault "zdiff3";
        pull.ff = mkDefault "only";
        push = {
          autoSetupRemote = mkDefault true;
          # A background fetch can advance an implicit lease. Also check the local reflog
          # for evidence that the branch incorporated the remote tip before a rewrite.
          useForceIfIncludes = mkDefault true;
        };
      };
    };

    delta = {
      enable = mkDefault true;
      enableGitIntegration = mkDefault true;
      options = {
        navigate = mkDefault true;
        syntax-theme = mkDefault "Catppuccin Mocha";
      };
    };
  };
}
