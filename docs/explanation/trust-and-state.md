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

## Prose policy

The CLI, editor and staged checks share the built-in Vale rules and a small vocabulary.
In a trial on the first 22 Markdown files, the Google style (0.7.2) raised 78 alerts.
Sixteen conflicted with the headings or punctuation of the decision template. It also suggested
changing “Touch ID” to “tap ID”. A short review of the claims, examples and order of steps
catches problems that a longer list of word substitutions misses.

## Runtime dependencies

The showcase pins the debugging skill by revision and content hash. It also asks Zed to
install extensions at startup. Those downloads fall outside the lock file. The editor,
terminal, browser, coding clients, inference engine and models remain operator choices.
A successful system build cannot verify those installations or their licenses.

A loopback listener limits network exposure. Other processes on the same Mac can still send
requests. The [service modules](../how-to/run-local-services.md) suit a trusted workstation
where the operator controls which applications run.

## Linux builder

The stock [Linux builder](https://github.com/NixOS/nixpkgs/blob/21757821b3c182b13d9a7eea3d907e0e8b2a83c3/doc/packages/darwin-builder.section.md)
uses a publicly known SSH host key. It is suitable only for local use. The key cannot establish
the identity of a remote machine.

When the builder is disabled, the pinned
[nix-darwin module](https://github.com/nix-darwin/nix-darwin/blob/4748a9b01d0df23ea74e42fe300c51a1900a5c20/modules/nix/linux-builder.nix#L175-L179)
removes its working directory before system checks run. The core module checks that path first
and stops activation if it exists. This protection belongs to the generation being activated.
A rollback can select a generation without it.
