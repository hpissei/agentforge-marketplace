# AI Video Production Assistant

Version 0.4.0 — cross-platform instruction package.

![AI Video Production Assistant production workflow](assets/production-workflow.svg)

Plan continuous AI films, select an image provider, review boundary frames and authorize WAN video only after explicit image approval. The portable source of truth is [continuous-production](skills/continuous-production/SKILL.md).

## Host setup

- **ChatGPT / Codex:** retain the existing .codex-plugin and plugin.json manifests for compatible hosts. Install through your host's supported plugin or skill mechanism. Connect Gemini and WAN separately where supported.
- **Claude Code:** load this directory as a plugin using the .claude-plugin/plugin.json manifest, or copy skills/continuous-production into .claude/skills/ in a project. Invoke the skill by name. Claude.ai users can upload the skill folder as a ZIP using its Skills interface if enabled; this is not a Claude.ai plugin installation.
- **Gemini CLI:** copy skills/continuous-production into .gemini/skills/ (project) or use a supported .agents/skills/ location. Alternatively add the text of SKILL.md to your Gemini context. Check the installed CLI version and skill discovery. Gemini web chat can use the instructions as a prompt; it does not automatically install this plugin.
- **GitHub Copilot:** copy skills/continuous-production into .github/skills/ in the target repository for supported agent surfaces. Alternatively use the included Copilot instructions as a repository instruction file. Check the specific Copilot surface for skill support.
- **Other agents:** load the portable SKILL.md as instructions, or use it as a manual prompt. Host-specific tools and permissions remain separate.

## Providers and safety gate

Choose Gemini, Pollinations Classic (subject to current terms, availability and limits), or manual image upload. Inspect tool schemas before calls. For Gemini explicitly request aspect_ratio 16:9 and a selected model where supported; do not silently fall back to square. Pollinations may lack reference conditioning and may have watermarks; verify current terms and commercial rights. Ask before sending private content to third parties.

Reuse the exact last frame of each scene as the next scene's first frame. Show all assets and versions for review. STOP until the user explicitly approves the exact images AND authorizes WAN generation. No paid retries or provider changes without permission. WAN 2.7 first/last reference requires an available compatible tool and accessible approved assets; otherwise provide manual prompts and a handoff. No credentials are included.

## Manual handoff

Provide the story, character bible, scene map, image prompts, asset IDs and versions, first/last frame mapping, motion prompts (under 5000 characters), duration, aspect ratio, voiceover, editing guidance and approval status. Distinguish prompts from generated assets. Do not claim that clips were generated or assembled when they were not.

## Compatibility notes

This is a portable skill and host adapters, not a hosted generation service. Support depends on the host, version, permissions and connected tools; no automatic cross-platform account connection is provided. Test each host with a small project before production. See [host adapters](adapters/README.md).

## Video scene prompt format
Every scene prompt includes its scene number and title and a `Voiceover: {Voiceover text}` line (use `Voiceover: None` for silence). Include frame IDs, duration, aspect ratio, motion, continuity and sound cues. Voiceover is a dubbing cue if the video provider does not support speech; record and mix it separately. Keep prompts under 5000 characters and retain the image approval and WAN authorization gate.

Example: `Scene 01 — The Empty House` followed by `Voiceover: The house had been waiting for him.`
