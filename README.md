# ai-sdlc kit

An end-to-end, AI-native development loop for Claude Code, in one install.

```
Discover → Specify ◆ → Design → Plan → Build → Verify → Review ◆ → Ship ◆ → Close ─┐
   ▲                                                                              │
   └──────────────────────────── findings feed back ─────────────────────────────┘
◆ = a person approves
```

- **OpenSpec** keeps specs in the repo: every change starts as a proposal and ends archived into living specs.
- **superpowers** does the engineering: worktrees, test-first, debugging, verification with evidence, code review.
- **Three human gates**: approve the spec, approve the merge, call go / no-go.

## Install (2 minutes)

You need [Claude Code](https://claude.com/claude-code) and [Node.js](https://nodejs.org) 22.20 or newer.

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/BintangDwitama/ai-sdlc-kit/main/scripts/install.ps1 -OutFile $env:TEMP\ai-sdlc-install.ps1; & $env:TEMP\ai-sdlc-install.ps1
```

**macOS / Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/BintangDwitama/ai-sdlc-kit/main/scripts/install.sh | bash
```

**Or by hand, inside Claude Code**

```
/plugin marketplace add BintangDwitama/ai-sdlc-kit
/plugin install ai-sdlc@ai-sdlc
```

Installing `ai-sdlc` also installs its dependencies: superpowers, the Karpathy guidelines and diagram-design.
Add `-WithUI` / `--with-ui` to the script for the UI plugins: impeccable (polish and audit) and Anthropic's frontend-design (visual direction).

## Set up a project (1 minute)

Open the project in Claude Code and run:

```
/ai-sdlc:sdlc-setup
```

It installs or checks the OpenSpec CLI, runs `openspec init`, adds a short block to `CLAUDE.md`,
and declares the plugins in `.claude/settings.json`. Commit `openspec/`, `.claude/` and `CLAUDE.md`:
teammates who open the repo are prompted to install the same plugins.

## Use it

Just describe the change: *"Add CSV export to the reports page."* The loop starts on its own.

| You | The agent |
|---|---|
| Describe the idea | Asks a few questions (`/openspec-explore`) |
| | Writes `openspec/changes/<name>/`: proposal, WHEN/THEN specs, design, tasks |
| **Approve the spec** | |
| | Plans, makes a worktree, writes failing tests, then code |
| | Runs tests, lint, build and pastes the output; security pass where it matters |
| **Approve the merge** | Reviews independently and gives you a five-minute summary |
| **Go / no-go** | Merges or opens the PR, lists deploy and rollback steps |
| | Archives the change into `openspec/specs/` |

Bugs skip the spec: *"bug: export drops the last row"* starts with a failing test.
One-line fixes skip the loop entirely.

## What's in the box

| Plugin | Installed | What it does |
|---|---|---|
| `ai-sdlc` | yes | The loop skill, the setup command, a security pass, and a one-line session-start note |
| `superpowers` | with ai-sdlc | Engineering skills used by stages 1 and 4–8 |
| `andrej-karpathy-skills` | with ai-sdlc | Always-on simplicity rules |
| `diagram-design` | with ai-sdlc | Diagrams for design docs |
| `impeccable` | optional | UI polish in Build, `/impeccable audit` in Verify. Skill only; no per-edit hook |
| `frontend-design` (Anthropic, official marketplace) | optional | UI visual direction in Design |
| `super-board` | optional | Autopilot: a GitHub Project board drains through build, QA, review and merge. It merges on its own; read its README first. |

Upstream plugins install from their own repositories, so you always get their authors' current versions.
See [NOTICE.md](NOTICE.md) for credits and licenses.

## Privacy and what runs

- `ai-sdlc`'s only hook prints one line of context at session start. It reads nothing but whether `openspec/` exists, and makes no network calls.
- superpowers adds its own session-start hook (loads its intro text).
- OpenSpec sends anonymous usage stats unless turned off; the install script and setup command turn them off.

## Uninstall

```
claude plugin uninstall ai-sdlc@ai-sdlc
claude plugin prune
claude plugin marketplace remove ai-sdlc
```

## License

MIT. Third-party work keeps its own license; see [NOTICE.md](NOTICE.md).
