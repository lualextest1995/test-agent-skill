#!/bin/bash
cp CLAUDE.md AGENTS.md
cp CLAUDE.md GEMINI.md
mkdir -p .github
cp CLAUDE.md .github/copilot-instructions.md

echo "✓ Synced CLAUDE.md → AGENTS.md, GEMINI.md, .github/copilot-instructions.md"