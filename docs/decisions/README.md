# Architecture decisions

| Record | Decision |
| --- | --- |
| [0001](0001-platform-and-module-boundaries.md) | Build the system and home together |
| [0002](0002-explicit-activation.md) | Require explicit activation |
| [0003](0003-public-and-private-configuration.md) | Keep personal facts downstream |
| [0004](0004-reproducible-quality-checks.md) | Separate source checks from Git checks |
| [0005](0005-agent-instructions.md) | Share instructions through native agent modules |
| [0006](0006-runtime-state.md) | Separate runtime state from declarations |
| [0007](0007-file-level-copyleft.md) | License the source under MPL-2.0 |

Record a decision when reversing it would change who owns state, who can apply changes, or how
another flake uses the modules. Routine option changes belong in the commit message.

Use the [minimal MADR 4.0.0 template](https://github.com/adr/madr/blob/4.0.0/template/adr-template-minimal.md)
with a unique four-digit prefix, status, date and consequences. The chosen option must match one of
at least two alternatives. Link a replacement from the old record when a decision changes.
