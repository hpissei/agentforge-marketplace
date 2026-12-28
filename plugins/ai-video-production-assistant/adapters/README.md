# Host adapters

All adapters use the same [skill](../skills/continuous-production/SKILL.md). Copy the skill folder rather than maintaining divergent copies.

## Claude
The .claude-plugin/plugin.json manifest identifies the Claude Code plugin. For project-only use copy the skill folder to .claude/skills/continuous-production/. For Claude.ai, package the skill folder as a ZIP and upload via Skills if your plan and settings allow it. Connect tools separately.

## Gemini CLI
Copy the skill folder to .gemini/skills/continuous-production/ or .agents/skills/continuous-production/ where supported. Verify with the CLI's skills list. For chat-only use, paste the skill instructions and supply references manually. Gemini image tools must be connected separately.

## GitHub Copilot
Copy the skill folder to .github/skills/continuous-production/ in a supported agent workspace. For surfaces without skills, copy copilot-instructions.md to .github/copilot-instructions.md in the target repository and supply the full skill as context. Existing repository instructions should be merged, not overwritten.

## ChatGPT / Codex
Use the existing host plugin manifests. For a project-level Codex skill, copy the skill folder to .agents/skills/continuous-production/. Configure provider tools separately. ChatGPT chat-only environments may require manual prompts or uploads.

## Verification
Ask the host to describe the approval gate, identify available image tools, and produce a two-scene plan with shared boundary F1. Confirm it does not start WAN without both explicit approvals. Test provider access and costs separately. No live provider integration is installed by these files.
