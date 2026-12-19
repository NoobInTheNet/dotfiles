# Trust and state

A lock file identifies the inputs to a build. It says nothing about whether those inputs are
safe to run. The same holds for a passing check. The checks run code from the checkout, and
the example inherits the nix-darwin default of disabled build sandboxing on macOS.

The Nix store can expose the source and generated files to other local users. A private flake
keeps account details out of the public repository, but it cannot protect a secret copied into
the store. Credentials belong in a separate runtime store.

Building produces a system directory. Activation runs privileged code, changes system settings
and starts Home Manager for the target account. A conflict with an existing user file can occur
after system changes have taken effect.

A retained generation can restore an earlier configuration. It cannot recover arbitrary changes
to user data or undo every side effect of activation. That is why the
[installation guide](../how-to/install-on-a-mac.md) starts with a backup.
