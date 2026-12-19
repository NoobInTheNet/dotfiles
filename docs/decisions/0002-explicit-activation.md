---
status: accepted
date: 2026-12-19
---

# Require explicit activation

## Context and Problem Statement

A build can succeed while a new profile conflicts with a file on the target Mac. Who decides when
to apply the result?

## Considered Options

- Let the operator activate
- Activate after each successful build

## Decision Outcome

Chosen option: "Let the operator activate", because only the operator can review local conflicts
and choose a recovery window.

### Consequences

Continuous integration stops at the build. The operator must install updates and check the result
on the Mac.
