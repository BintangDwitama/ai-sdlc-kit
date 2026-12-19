---
name: sdlc-setup
description: Sets up the current project for the ai-sdlc loop - installs or checks the OpenSpec CLI, runs openspec init for Claude Code, adds the loop to CLAUDE.md and pre-declares the plugins in .claude/settings.json so teammates are prompted to install them. Use when the user runs /ai-sdlc:sdlc-setup, asks to set up or onboard a project for the workflow, or when the session-start note says the project is not set up yet.
---

# Set up this project for the ai-sdlc loop

Work through the steps in order. Tell the user in one line what each step will do
before doing it. Ask before anything that installs software, changes global config
or overwrites a file. Do not commit; tell the user what to commit at the end.

## 1. Check the basics
- Confirm the working directory is the project root (a git repository). If it is
  not a git repository, ask whether to run `git init` or stop.
- Run `node --version`. OpenSpec needs Node.js 22.20.0 or newer. If it is missing
  or older, stop and tell the user to install a current Node.js LTS from nodejs.org.

## 2. OpenSpec CLI
- Run `openspec --version`.
- If it is missing, ask: "Install the OpenSpec CLI globally with npm?" On yes, run
  `npm install -g @fission-ai/openspec@latest`.
- OpenSpec sends anonymous usage stats (command names and version) unless turned
  off. Ask: "Turn off OpenSpec's anonymous usage stats?" On yes, run
  `openspec config set telemetry.enabled false`.

## 3. Initialise OpenSpec in the project
- If `openspec/` already exists, skip to step 4 and say so.
- Otherwise run `openspec init --tools claude --scope project --no-animation`.
  Always pass `--scope project`: without it OpenSpec writes its skills to the
  user's home folder for every project instead of into this repository.
- Confirm `openspec/` and the `openspec-*` skills under `.claude/skills/` now exist.
  (It also writes copies under `.agents/skills/` for other agents; that is expected.)

## 4. CLAUDE.md
- Read `templates/claude-md-block.md` from this skill's folder.
- If the project's `CLAUDE.md` already contains the line `## How we work (ai-sdlc)`,
  leave it alone and say so.
- Otherwise append the block to `CLAUDE.md` (create the file if missing), with one
  blank line before it. Never remove or rewrite existing content.

## 5. Team settings
- Read `templates/settings-snippet.json` from this skill's folder.
- Merge it into `.claude/settings.json` (create the file if missing):
  add the `ai-sdlc` entry under `extraKnownMarketplaces` and the plugin keys under
  `enabledPlugins`. Keep every existing key and value; if a key already has a
  different value, keep the existing value and mention it.
- Before writing, replace `OWNER/REPO` in the snippet with the marketplace source
  this plugin was installed from. Find it with `claude plugin marketplace list`.
  If it was added from a local path, skip this step and say teammates will need
  the public repository instead.
- Write valid JSON and re-read the file to check it parses.

## 6. Report
Tell the user, briefly:
- what was installed, created or changed (paths);
- to commit `openspec/`, `.claude/` and `CLAUDE.md` so teammates get the same setup;
- that teammates who trust the folder are prompted to add the marketplace, then run
  `claude plugin install ai-sdlc@ai-sdlc --scope project` once;
- how to start: describe a feature and the loop begins, or run `/openspec-explore`.
