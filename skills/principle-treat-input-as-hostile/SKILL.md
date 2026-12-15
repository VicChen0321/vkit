---
name: principle-treat-input-as-hostile
description: "Every value from outside the trust boundary is an attack until proven otherwise. Apply when: code handles external input, builds a query, command, path, or markup, checks who may act on what, or touches secrets or personal data."
disable-model-invocation: true
---

# Treat input as hostile

Every value from outside the trust boundary is an attack until proven otherwise. **boundary-discipline** says where to check; this says what to stop.

**Apply when:** code handles external input (requests, messages, files, headers, webhooks, third-party responses), builds a query, command, path, or markup, checks who may act on what, or touches secrets or personal data.

- Validate against an allowlist of what is valid: type, length, range, format. Reject the rest. Never try to strip out the bad parts.
- Never build SQL, shell commands, HTML, file paths, LDAP or template expressions by concatenating input. Use parameterized queries, argument arrays, and the framework's context-aware encoding. Resolve paths and confirm they stay inside the allowed root.
- Authorize every request on the server, per object, by checking that this caller may perform this action on this record. An ID from the client is a claim, not proof. Never rely on hidden fields, client checks, or unguessable IDs.
- Fail closed. A missing rule, an unknown role, or an error during a check denies.
- Grant the least privilege that works: narrow scopes, read-only where possible, short-lived credentials.
- Keep secrets out of code, config in the repository, logs, error messages, and URLs. Mask personal data in logs.
- Use vetted libraries for cryptography, hashing passwords, tokens, and randomness. Never write your own.
- Never deserialize untrusted data into arbitrary types. Restrict the allowed types, or parse into plain data first.
- Outbound requests to a URL that came from input go through an allowlist of hosts.

**Signs you skipped it:** string-built queries; `findById(id)` with no owner check; a catch block that lets the request through; a token or password in a log line or a test fixture; an endpoint guarded only by the UI hiding its button.
