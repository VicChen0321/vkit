---
name: principle-boundary-discipline
description: "Guard the edges, trust the inside. Apply when: wiring validation, error handling, or adapters to anything external: HTTP, message queues, CLIs, config, databases, third-party APIs."
disable-model-invocation: true
---

# Boundary discipline

Guard the edges, trust the inside.

**Apply when:** wiring validation, error handling, or adapters to anything external: HTTP, message queues, CLIs, config, databases, third-party APIs.

- Parse and validate external input once, at the boundary, into internal types.
- Inside the boundary, trust those types. Do not re-check the same thing at every layer.
- Keep business logic in pure functions that take parsed data and return results. Side effects live at the edges.
- Translate external errors into domain errors at the boundary, so the core never handles a transport detail.

**Signs you skipped it:** null checks on values that cannot be null; HTTP status codes inside business logic; the same validation in the controller, the service, and the repository.
