# Ira Reel Storyboard

A portable instruction-based skill for cinematic 9:16 discovery reels featuring Ira.

## Usage
Invoke /ira-reel-storyboard in Claude Code, or explicitly load SKILL.md in other agents. Provide a topic and optional reference photos. Example: Create a 40-second Ira reel about Lotus Mahal in Hampi with first/last frame prompts and narration.

## Installation
Copy this directory into the host's supported skills location. Claude Code: .claude/skills/ira-reel-storyboard/; Gemini CLI: .gemini/skills/ira-reel-storyboard/; Codex: .agents/skills/ira-reel-storyboard/; Copilot: .github/skills/ira-reel-storyboard/ where supported. Check host documentation and reload. For ChatGPT or other hosts without skill installation, attach or paste the instructions.

## Invocation control
The Claude Code frontmatter disables automatic model invocation; invoke manually. Other hosts may ignore or reject this field. For strict portable validators remove disable-model-invocation from a copy and enforce manual invocation in the host. This is not a security boundary.

## Workflow
Topic and references → scene arc → image prompts → voiceover → review. No automatic publishing or paid API access is granted. Reference photos should be supplied for visual fidelity.
