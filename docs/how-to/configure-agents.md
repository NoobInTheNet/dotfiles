# Configure coding agents

Import `dotfiles.homeModules.agents` to configure Claude Code, Codex and OpenCode 2. Install
the clients separately. To use only Codex and let Nix install it, add these settings to your
Home Manager module.

```nix
{
  programs.claude-code.enable = false;
  programs.opencode.enable = false;
  programs.codex.package = pkgs.codex;
}
```

Check for existing settings files before activation. Back up your work and reconcile the settings
you need. The module uses Home Manager's immutable settings by default. Keep authentication in
the client. Claude Code has an unfree license. This flake makes no license exceptions.

Review the [instructions](../../config/agents/engineering.md) and
[writing skill](../../config/agents/skills/review-prose/SKILL.md). Add a reviewed directory with
`dotfiles.agents.extraSkills.my-skill = ./my-skill;`. Include a `SKILL.md` and pin external sources.
The skill runs with the client's permissions.

The [showcase](../../hosts/showcase.nix) adds the
[diagnosing-bugs skill](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/diagnosing-bugs)
under the [upstream MIT license](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/LICENSE).
Review the instructions and script template before adopting that pin. The base agent module
ships only the local writing skill.

Start a new session and check its active rules before opening a sensitive project. Claude Code
and OpenCode ask about shell commands. Codex permits workspace writes with network access off
in its sandbox. Local rules can change these defaults. A file rule cannot restrict every way
a shell command can read a file.
