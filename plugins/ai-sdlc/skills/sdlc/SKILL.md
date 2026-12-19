---
name: sdlc
description: The team's end-to-end development loop (discover, specify, design, plan, build, verify, review, ship, close). Use at the start of any feature, change, refactor or bug fix bigger than a one-file edit, when the user says "build", "add", "implement", "change", "fix this bug", or asks what to do next on a change. Not for questions, explanations or one-line fixes.
---

# The AI-native SDLC loop

Run every change bigger than a one-file fix through these nine stages, in order.
A stage is done when its output exists, not when you believe it is done.
Stop at each **GATE** and wait for the user's explicit approval before going on.

Skills named below come from plugins in the `ai-sdlc` marketplace. If one is not
installed, say which, do that stage by hand, and suggest `/ai-sdlc:sdlc-setup`.

Bugs: skip stages 1–3. Start at stage 5 with `superpowers:systematic-debugging`
and a failing test that reproduces the bug.

## 1. Discover
Turn the request into a framed problem: who, what hurts, what done looks like,
what is out of scope. Ask before assuming; ask one question at a time.
- Use `/openspec-explore`, or `superpowers:brainstorming`.
- Output: a short problem statement and a chosen direction, agreed with the user.

## 2. Specify — GATE
- Run `/openspec-propose <kebab-case-change-name>`.
- Output: `openspec/changes/<name>/` with `proposal.md`, `specs/` (requirements as
  WHEN/THEN scenarios), `design.md`, `tasks.md`.
- **Stop. Show the user the files and wait for "approved".** Apply their edits first.

## 3. Design
Decide only what the change turns on: interfaces, data model, boundaries.
- New API or data model: record the decision and the rejected option in `design.md`.
- Flow crossing three or more components: add a diagram with `diagram-design`.
- UI work: set the visual direction with `frontend-design` before writing
  components (install: `claude plugin install frontend-design@claude-plugins-official`).
- Output: an updated `design.md`.

## 4. Plan
- Use `superpowers:writing-plans`. One task = one unit that ends in a passing check.
- Order tasks so each can be verified on its own.
- Output: an ordered plan that matches `tasks.md`.

## 5. Build
- Work in a git worktree (`superpowers:using-git-worktrees`), never on main.
- `superpowers:test-driven-development`: write the failing test first, then the
  smallest code that passes.
- Independent tasks may run in parallel with `superpowers:subagent-driven-development`.
- Run `/openspec-apply-change` so `tasks.md` is ticked as tasks finish.
- Stuck on a failure: `superpowers:systematic-debugging`. Don't guess.
- UI that works but looks plain or off: `/impeccable polish` on that screen.
- Output: commits on a branch, tests green.

## 6. Verify
- `superpowers:verification-before-completion`: run the test, lint and build
  commands and paste their real output. No "should pass".
- Code touching auth, user input, sessions, file uploads, secrets or third-party
  calls: run `ai-sdlc:security-and-hardening`.
- Code changing UI: run `/impeccable audit` on the changed screens and include
  its findings, fixed or explained, in the evidence.
- Output: evidence that every check passed.

## 7. Review — GATE
- `superpowers:requesting-code-review` for an independent review; address findings
  with `superpowers:receiving-code-review`.
- Give the user a five-minute summary: what changed, why, risks, how it was verified.
- **Stop. Never merge without the user's explicit approval.**

## 8. Ship — GATE
- `superpowers:finishing-a-development-branch` to merge or open the PR cleanly.
- For a release: list the deploy steps and the rollback plan, then **wait for go / no-go**.

## 9. Close
- Run `/openspec-archive-change` so `openspec/specs/` describes the running system.
- Note in two or three lines what went wrong or took long. A lesson that repeats
  becomes a skill or a CLAUDE.md rule (`superpowers:writing-skills`).

## Ground rules throughout
- Smallest change that works. No speculative abstractions or unrequested features.
- When unsure, ask. When the plan turns out wrong, stop and say so.
- Never read or print secrets; never force-push; never delete outside the project.
