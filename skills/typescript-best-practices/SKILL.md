---
name: typescript-best-practices
description: TypeScript rules that make the compiler reject bugs, with code examples. Use when reading, writing, or reviewing any .ts or .tsx file.
---

# TypeScript best practices

Read the **type-system-discipline** principle first. It says what to aim for in any typed language, and this skill says how in TypeScript. Code examples for each rule are in `references/patterns.md`.

| Rule | Summary |
|---|---|
| Discriminated unions | Model variants with a literal `kind` field, so an impossible state cannot be written. No bag of optional fields that must agree. |
| Branded types | Brand primitives with `& { readonly __brand: "X" }` so two IDs cannot be swapped. A brand comes only from a type guard that checks the value (`input is OrderId`), never from `as`. |
| Constructive modeling | Build the shape so the illegal value cannot be constructed. Use `[T, ...T[]]` for non-empty, `[T, T][]` for even length, and `start` plus `durationMs` for a range. A runtime check is not a substitute. |
| Simplest total type | Keep `T[]` while every operation on it is total. Strengthen it only where the loose type forces `!`, a cast, or a "should never happen" throw. |
| `unknown` over `any` | Data from outside is `unknown` until it is parsed. |
| Schemas before guards | Before writing a guard field by field, use the repository's schema library and infer the type from the schema, such as `z.infer`. |
| No `as` casts | An `as` can crash at runtime. Cast only a value that was already validated. |
| Narrowing order | A switch on the discriminant, then `in`, then `typeof` or `instanceof`, then a type guard. `as` comes last. |
| Type guards | A guard checks everything its name claims. A guard that lies is worse than `as`, because its name says the value is safe. Name it `isX` or `hasX`. |
| Exhaustiveness | Put `const unhandled: never = value;` in the default branch, so adding a variant breaks the build. |
| `satisfies` over `as` | `satisfies` checks a value against a type without widening its literals. |
| Boundary validation | Parse data where it enters into a named domain type, and trust that type inside. `Record<string, unknown>` stops at the parse (**boundary-discipline**). |
| Derived types | Use `Pick`, `Omit`, `Parameters`, `ReturnType`, `Awaited`, and `typeof` before declaring a new interface for a shape that exists. |
| Object arguments | Pass one object instead of positional arguments, so each call site names its values. Skip this on hot paths such as parsers and per-frame code. |
| Real tests | Run real code instead of mocking it. Mock only what cannot run locally (**test-behavior-not-implementation**). |
| Structured logs | Log through the project's structured logger, with an ID that traces the request. No `console.log` in shipped code. |
