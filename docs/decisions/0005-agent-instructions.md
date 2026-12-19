---
status: accepted
date: 2026-12-19
---

# Share instructions through native agent modules

## Context and Problem Statement

How can three tools follow the same engineering practices while each retains its own permissions?

## Considered Options

- Use Home Manager for each tool
- Translate one permission language into three formats

## Decision Outcome

Chosen option: "Use Home Manager for each tool", because each tool already reads instructions
and skills from files. The tools disagree about how to grant permission.

### Consequences

One edit changes the shared instructions. We review each permission in its own format.
A user or project can override preferences. Instructions alone cannot enforce access control.
