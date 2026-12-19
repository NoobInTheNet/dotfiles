# Security

Report vulnerabilities against the current default branch. In the repository's **Security** tab,
choose **Report a vulnerability**. If private reporting is unavailable, open an issue asking
for a private channel and omit the details.

Include the revision, the affected module or command, and a minimal example using invented data.
Remove credentials and personal information from logs. If a credential was exposed, revoke it
at the provider before sharing a report.

Review changes to the lock file, workflows, hooks and activation scripts before running them.
A successful build cannot establish that a configuration is safe for your machine.
See [trust and state](docs/explanation/trust-and-state.md).
