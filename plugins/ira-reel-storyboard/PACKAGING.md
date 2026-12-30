# Packaging

For ChatGPT/Codex, ZIP the contents of this plugin directory, including hidden `.codex-plugin/` and `skills/`. The archive must contain `.codex-plugin/plugin.json` and `skills/ira-reel-storyboard/SKILL.md` at the root (or inside one top-level directory). Do not ZIP the whole marketplace. Use the Codex manifest for OpenAI; `.claude-plugin/plugin.json` is for Claude Code. The `disable-model-invocation` field is Claude-specific; remove it from a copy if a host rejects it. Host validation and runtime testing are still required.
