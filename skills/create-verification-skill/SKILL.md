---
name: create-verification-skill
description: Generates a project-local skill that drives the real app the way a user does (launch, health check, drive a feature, capture evidence, clean up), plus a map of the app's user-facing features. Proves the generated skill by running it once. Use for /create-verification-skill, "make a verify skill for this repo", or when proving changes on the real artifact keeps costing setup time.
disable-model-invocation: true
---

# Create a verification skill

**prove-it-works** asks for proof on the real artifact. In most repositories that proof costs the same setup every time: start the app, get it into a usable state, drive it, capture what happened. This skill builds that once, as a project-local skill the next agent can follow mid-task without ever having seen the app (**build-the-lever**).

It writes files into the project you run it in, never into vkit.

## 1. Read the repository before asking the user

Answer these from the code. Ask the user only what the repository cannot tell you.

- **Surface**: what a user touches. A web UI, a CLI or TUI, an API, a desktop or mobile app, a library, a job. Pick the primary one and note the rest.
- **Run**: how the app starts locally. Prefer the repository's documented command (package scripts, Makefile, Justfile, README). Note ports, environment variables, seed data, and authentication.
- **Drive**: how an agent can operate it. Existing harnesses first: end-to-end specs, HTTP collections, scripts. Then a generic recipe: HTTP calls for a service, a browser driver for a web UI, a PTY or terminal multiplexer session for a CLI or TUI.
- **Observe**: what evidence can be captured. Response bodies, screenshots, terminal transcripts, logs, exit codes, database rows, files written, messages sent.
- **Isolate**: whether two instances can run side by side (ports, data directories, profiles). If not, the generated skill says so; refusing to drive an instance someone else is using beats corrupting their session.

If the checkout does not build or start as it is, fix that or report exactly what fails before generating anything. A skill written against a broken base teaches wrong steps.

## 2. Choose where it lives

Use the folder the repository already keeps project skills in. When it has none, use `.agents/skills/verify-<app>/` and link it into the folders of the other harnesses the team uses, then confirm that each harness lists the skill. Tell the user where it went and why.

## 3. Write the skill

Write `verify-<app>/SKILL.md` with frontmatter and these sections, each filled from what step 1 found. The frontmatter holds `name: verify-<app>` and a `description` naming the app, its surface, and when to use it. Without frontmatter the skill never registers. Leave no placeholders.

- **Launch**: the exact command, and how to tell the app is usable, not only that a process answers. A database that accepts connections can still be running its init scripts. It must reach a usable state from an empty data directory, migrations and seed data included. For a short-lived CLI, launch means building once, then running each drive in its own isolated session.
- **Doctor**: one read-only check that answers "is this instance worth driving": the process is up, the build is the expected one, the port belongs to this instance, the credentials work. Run it first whenever something looks off.
- **Drive**: the recipe with real routes, commands, and selectors from this repository, not examples. Prefer stable handles (route paths, accessibility labels, data attributes, prompt strings) over coordinates and tab order.
- **Evidence**: what to capture and where it goes, and the proof standard: drive the real user path, not internal setters or test-only endpoints; capture the action and the resulting state, not only the final screen; verify side effects (rows, files, messages) alongside what is visible; mock only where production already isolates an external system. When the safe path is a dry run or test mode, observe what it skips instead of trusting its name.
- **Cleanup**: how to stop what the run started. Stop processes by the ID you started, never by name. Cleanup removes instances and scratch state, never the evidence.
- **Helpers**: any script the skill ships is executable, and the skill shows how to call it.

Never write secrets into the skill. Name the environment variable or the secret store entry instead.

## 4. Seed the feature map

Create `verify-<app>/features/README.md` as an index, plus one file for each of the top three to five user-facing features you can identify from routes, commands, menus, or documentation. Each file answers, from the user's side, under these headings:

- **Sub-features**
- **How to reach it**: the user's path, not the code path.
- **Driving it**: the steps with the skill's harness.
- **Done looks like**: the observable end state that proves it works.
- **Gotchas**: preconditions the seed data lacks, flaky spots, and why.

When the seed data lacks a precondition a journey needs, the journey reports a failure and the reason goes under Gotchas. Never weaken a journey to make it pass. A proof that drives one convenient entry point is incomplete when the map lists others.

## 5. Prove the generated skill

Follow its instructions end to end once: launch, doctor, drive one mapped feature, capture evidence, clean up. After cleanup, confirm the evidence still exists where the skill says it goes. Fix whatever fails, and run the cleanup after every failed attempt so broken runs do not strand processes or ports. A generated skill that was never run is a draft.

If you proved it in a stand-in for the real target (a container instead of a fresh machine, a local stack instead of a shared one), list every setup step the stand-in did that the target will not. Those steps stay unverified.

## Reply

Where the skill lives and how a harness finds it; the surface and harness chosen; the features mapped; the proof run with its evidence path; and anything unverified, with the reason.
