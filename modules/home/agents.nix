# SPDX-License-Identifier: MPL-2.0
{ config, lib, ... }:
let
  inherit (lib) mkDefault;
  common = {
    enable = mkDefault true;
    package = mkDefault null;
    context = mkDefault ../../config/agents/engineering.md;
    skills = {
      review-prose = mkDefault ../../config/agents/skills/review-prose;
    }
    // config.dotfiles.agents.extraSkills;
  };
in
{
  options.dotfiles.agents.extraSkills = lib.mkOption {
    type = lib.types.attrsOf lib.types.path;
    default = { };
    description = "Reviewed skill directories keyed by their discovery names.";
  };

  config.programs = {
    claude-code = common // {
      settings.permissions = {
        defaultMode = mkDefault "default";
        ask = mkDefault [ "Bash" ];
        deny = mkDefault [
          "Read(./.env)"
          "Read(./.env.*)"
        ];
      };
    };
    codex = common // {
      settings = {
        sandbox_mode = mkDefault "workspace-write";
        sandbox_workspace_write.network_access = mkDefault false;
        approval_policy = mkDefault "on-request";
      };
    };
    opencode = common // {
      settings = {
        share = mkDefault "disabled";
        # OpenCode 2 uses the last matching rule.
        permissions = mkDefault [
          {
            action = "shell";
            resource = "*";
            effect = "ask";
          }
          {
            action = "read";
            resource = "*.env";
            effect = "deny";
          }
          {
            action = "read";
            resource = "*.env.*";
            effect = "deny";
          }
        ];
      };
    };
  };
}
