# Pro Article Writer

Portable, role-aware article-writing skill for Claude, ChatGPT/Codex, Gemini CLI, Google Antigravity and GitHub Copilot. Originally created and used in Claude. The canonical instructions are in SKILL.md; supporting assets must stay with it.

## Contents
- SKILL.md — activation and workflow
- assets/article-template.md — Markdown skeleton
- references/article-blueprint.md — section-by-section blueprint
- references/role-profiles.md — role-specific writing lenses
- adapters/copilot-instructions.md — optional Copilot repository instructions

## Installation
Copy the entire folder into the appropriate project skill directory (keep the folder name pro-article-writer):

| Host | Project location |
| --- | --- |
| Claude Code | .claude/skills/pro-article-writer/ |
| OpenAI Codex | .agents/skills/pro-article-writer/ |
| Gemini CLI | .gemini/skills/pro-article-writer/ |
| Google Antigravity | .agents/skills/pro-article-writer/ |
| GitHub Copilot | .github/skills/pro-article-writer/ |

Host versions and supported skill paths vary. Check your host's current documentation and reload the agent. For Copilot environments without skill discovery, merge adapters/copilot-instructions.md into .github/copilot-instructions.md and keep the skill folder in the repository; do not overwrite existing instructions. For ordinary ChatGPT or Claude chats, upload the skill and its supporting files or paste the instructions; native skill installation depends on the product surface. Codex is a separate agent environment.

## Usage
“Use Pro Article Writer to write a detailed Medium article about retrieval-augmented generation from the perspective of an AI architect, with diagrams and practical examples.”

Specify topic (required), role, audience, platform, length, tone, language and sub-focus as desired. Defaults: Medium, 4,000–8,000 words, warm conversational tone, curious beginner to intermediate audience. Ask for a shorter article or series to change the output.

## Research and output
Use available browsing for current claims and cite sources; do not invent facts or credentials. The skill creates a slug-named Markdown file when the host supports it, otherwise returns Markdown in chat. File creation and browsing depend on the host. This is an instruction-based skill, not an API service; it does not grant tool access or require a paid API. Review factual claims before publishing. Never commit credentials.
