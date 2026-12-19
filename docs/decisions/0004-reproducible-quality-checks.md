---
status: accepted
date: 2026-12-19
---

# Separate source checks from Git checks

## Context and Problem Statement

A flake source snapshot has no commit history. Where should checks run when some need the
repository and others need only the source?

## Considered Options

- Keep Git checks in the checkout
- Run all checks in a shell script

## Decision Outcome

Chosen option: "Keep Git checks in the checkout", because Nix can cache the remaining checks
without copying Git history into the store.

### Consequences

The full check requires a Git checkout. A source archive can still build the host and run the
checks that depend only on files.
