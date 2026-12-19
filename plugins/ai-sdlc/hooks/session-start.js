// Adds one line of context at session start so the agent knows the loop exists.
// No network access, no file writes.
const fs = require("fs");
const path = require("path");
const hasSpecs = fs.existsSync(path.join(process.cwd(), "openspec"));
const text = hasSpecs
  ? "This project uses the ai-sdlc loop. For any feature, change or bug fix bigger than a one-file edit, follow the ai-sdlc:sdlc skill, including its approval gates."
  : "The ai-sdlc loop is installed but this project is not set up for it yet (no openspec/ folder). If the user starts a feature or change, suggest running /ai-sdlc:sdlc-setup once.";
process.stdout.write(JSON.stringify({ hookSpecificOutput: { hookEventName: "SessionStart", additionalContext: text } }));
