---
status: accepted
date: 2026-12-19
---

# Build the system and home together

## Context and Problem Statement

A shell can depend on both a system profile and user files. Which release should own the pair?

## Considered Options

- Integrate Home Manager with nix-darwin
- Activate Home Manager separately

## Decision Outcome

Chosen option: "Integrate Home Manager with nix-darwin", because one build can validate
both profiles against the same package set.

### Consequences

Updating a user file on this host goes through the system rebuild. Home Manager still runs its
activation as the account owner. A failure there can leave the system only partly updated.
