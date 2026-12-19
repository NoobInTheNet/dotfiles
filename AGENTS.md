# Working in this repository

- Keep the example buildable with public inputs and a fictional account. Keep account names,
  hostnames and state versions in the host file. Do not read the operator's environment.
- Use upstream module options. Put a setting in the core only when another host can inherit it
  safely. Verify changes through the exported module or the built system.
- Never activate a host, change Git identity or add a sign-off for someone else.
- Stage new source files so Nix can see them. Run `nix fmt`, review the diff, then run
  `nix run --no-write-lock-file .#check`. Report any checks you could not run.
- Update the [documentation](docs/README.md) when a command, output or state boundary changes.
