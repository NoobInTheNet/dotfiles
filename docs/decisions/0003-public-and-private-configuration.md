---
status: accepted
date: 2026-12-19
---

# Keep personal facts downstream

## Context and Problem Statement

How can a reader build the example without access to an owner's account or private repositories?

## Considered Options

- Import the public module in a private flake
- Give the public flake a private input

## Decision Outcome

Chosen option: "Import the public module in a private flake", because the public dependency graph
then contains only inputs available to every reader.

### Consequences

The example uses a fictional account. Each operator owns a separate lock file and must test
updates against their own host. Secrets still belong outside the Nix store.
