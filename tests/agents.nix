# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  inherit (self.darwinConfigurations.showcase) config;
  user = config.home-manager.users.${config.system.primaryUser};
  skill = user.dotfiles.agents.extraSkills.diagnosing-bugs;
in
assert builtins.all (app: app.enable && app.package == null) (
  with user.programs;
  [
    claude-code
    codex
    opencode
  ]
);
pkgs.runCommandLocal "agents"
  {
    nativeBuildInputs = [
      pkgs.jq
      pkgs.taplo
    ];
  }
  ''
    cd ${user.home.activationPackage}/home-files
    for context in .claude/CLAUDE.md .codex/AGENTS.md .config/opencode/AGENTS.md; do
      cmp "$context" ${../config/agents/engineering.md}
      cmp "$(dirname "$context")/skills/review-prose/SKILL.md" ${../config/agents/skills/review-prose/SKILL.md}
      cmp "$(dirname "$context")/skills/diagnosing-bugs/SKILL.md" ${skill}/SKILL.md
    done
    jq -e '.permissions.ask | index("Bash") != null' .claude/settings.json
    taplo get -f .codex/config.toml -o json | jq -e '.sandbox_mode == "workspace-write" and .sandbox_workspace_write.network_access == false'
    jq -e '.share == "disabled" and any(.permissions[]; .action == "shell" and .effect == "ask")' .config/opencode/opencode.json
    touch "$out"
  ''
