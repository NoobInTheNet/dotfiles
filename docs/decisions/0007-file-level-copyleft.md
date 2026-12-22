---
status: accepted
date: 2026-12-22
---

# License the source under MPL-2.0

## Context and Problem Statement

People copy single files from a dotfiles repository. Should a changed copy that someone
distributes stay open?

## Considered Options

- Stay on MIT
- Move to MPL-2.0

## Decision Outcome

Chosen option: "Move to MPL-2.0", because its copyleft covers each file. A published improvement
to one of these files stays available, and files written by others keep their own license.

### Consequences

Private use carries no obligation. You can copy a module into a configuration that you do not
distribute. Whoever distributes a copied or changed file must keep it under MPL-2.0 and offer its
source, even inside a repository with another license. MIT asked only for the notice.

Each source file names its license in a header, and `reuse lint` rejects a file without license
information. Revisions published before this change remain available under MIT.
