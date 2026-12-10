---
name: principle-type-system-discipline
description: "Let the compiler reject bugs before tests have to catch them. Apply when: designing types or signatures in any typed language."
disable-model-invocation: true
---

# Type system discipline

Let the compiler reject bugs before tests have to catch them.

**Apply when:** designing types or signatures in any typed language.

- Make illegal states unrepresentable: model alternatives as a sum type (sealed interfaces, enums with data, tagged unions), not as optional fields that must agree.
- Give semantic primitives their own type (an order ID is not a user ID, even if both are strings).
- Parse external data at the boundary into precise types; do not pass raw maps or strings inward.
- Handle every variant exhaustively, so adding a variant breaks the build where it must be handled.
- Derive types from the authoritative schema (API spec, database schema, protobuf) instead of writing them twice.
- Prefer immutable values. Reach for casts, `any`, raw types, or unchecked suppression only at a boundary, with a reason.

**Signs you skipped it:** two nullable fields where exactly one must be set; a `default` branch that throws "unreachable"; the same ID type used for different entities.
