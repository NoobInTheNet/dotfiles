# Security policy

Report a vulnerability privately. Never open a public issue or pull request for it.

## How to report

Use [private vulnerability reporting](https://github.com/NoobInTheNet/dotfiles/security/advisories/new)
on this repository. Include

- the commit, and the affected module, script or workflow
- the steps to reproduce the problem with invented data
- the impact, and what an attacker needs first

Remove credentials and personal information from logs. If a credential was exposed, revoke it at
the provider before you send the report. Reproduce a finding from a scanner or an AI tool yourself
first.

## Supported version

Only the latest commit of `main` receives security fixes. The repository has no releases. If you
import a module, update your own lock file to receive a fix.

## What to expect

One person maintains this repository. These are targets, not guarantees.

- You get a first answer within 14 days.
- You get an update when the assessment or the plan changes, until the report is closed.
- Details become public when a fix lands, or 90 days after the report. We can agree on another
  date.
- The advisory credits you if you want it. There is no bounty.

## In scope

- **Activation:** a module or activation script that runs unexpected code as root, or deletes data
  that it claims to protect.
- **Trust boundaries:** the Touch ID setting for `sudo`, the SSH signing setup, and the default
  permissions of the coding agents.
- **Exposure:** a local service that listens beyond loopback or lets other accounts read its
  private files, or a secret that a module copies into the Nix store.
- **Checks:** a hook, task or workflow that runs untrusted input as code or leaks a token.
- **Personal data:** a private account name, address or credential in a file or in the history.

## Out of scope

- A vulnerability in Nix, nix-darwin, Home Manager or a packaged program. Report it to that
  project. An unsafe setting chosen here is in scope.
- An attack that needs control of your account or root access first.
- The limits that [Trust and state](docs/explanation/trust-and-state.md) already describes, such
  as other processes on the same Mac that can reach a loopback service.

No third party has audited this repository. A successful build does not show that a configuration
is safe for your machine. Review changes to the lock file, workflows, hooks and activation scripts
before you run them.
