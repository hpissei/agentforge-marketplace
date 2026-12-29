# Invocation and portability

The Claude Code SKILL.md field `disable-model-invocation: true` makes a skill user-invoked only, e.g. /pro-article-writer. It is not a universal Agent Skills field. Claude.ai skill packaging can reject it. See https://code.claude.com/docs/en/skills .

For strict portable hosts, copy the skill and remove that frontmatter field. Use the host's manual invocation controls if available; do not assume equivalent enforcement. Claude Code accepts the field in plugin skills. Manual invocation does not replace approval for external actions.

Existing skills: ai-video-production-assistant (continuous-production), pro-article-writer, and ira-reel-storyboard. For Claude Code invoke /continuous-production, /pro-article-writer, or /ira-reel-storyboard (plugin namespacing may apply). Keep supporting files with the skill. For Gemini CLI, Codex and Copilot consult their supported skill directories; for ChatGPT attach the instructions or use a supported skill surface. Compatibility is instruction-based, not independently runtime-tested.
