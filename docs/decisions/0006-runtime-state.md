---
status: accepted
date: 2026-12-19
---

# Separate runtime state from declarations

## Context and Problem Statement

Who owns credentials, downloaded models and settings that an application rewrites?

## Considered Options

- Let each service own its state
- Merge user files during activation

## Decision Outcome

Chosen option: "Let each service own its state", because each service can initialize private files
when it starts. The build needs only public settings and paths.

### Consequences

Home Manager declares how to start a service. A rebuild leaves its data alone. Operators must
back up that data separately and check external executables before starting the service.
