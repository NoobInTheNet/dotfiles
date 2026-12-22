# Working in this repository

- Keep the example buildable with public inputs and a fictional account. Keep account names,
  hostnames and state versions in the host file. Do not read the operator's environment.
- Use upstream module options. Put a setting in the core only when another host can inherit it
  safely. Verify changes through the exported module or the built system.
- Start each new source file with the SPDX license comment that its neighbors carry, after any
  shebang. List a file that cannot hold a comment in [`REUSE.toml`](REUSE.toml).
- Follow [`CONTRIBUTING.md`](CONTRIBUTING.md). Disclose your help with an `Assisted-by` trailer.
- Never activate a host, change Git identity or add a sign-off for someone else.
- Never push to `main`, merge, or open an issue or pull request on your own. Open drafts only when
  the maintainer asks.
- Stage new source files so Nix can see them. Run `nix fmt`, review the diff, then run
  `nix run --no-write-lock-file .#check`. Report any checks you could not run.
- Update the [documentation](docs/README.md) when a command, output or state boundary changes.
