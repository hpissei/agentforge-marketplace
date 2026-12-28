# AI Video Production Assistant

**Version:** 0.3.0 | **Category:** Video production | **Marketplace:** AgentForge

An instruction-driven plugin for planning continuous AI films, selecting an image provider, reviewing still frames, and generating WAN video only after explicit approval.

## Features
- Gemini (Nano Banana) or free Pollinations alternative, subject to availability and terms
- Manual image upload and review
- Character references, storyboard and boundary-frame continuity
- WAN 2.7 first/last reference workflow with mandatory human approval
- Production ledger, voiceover and editing guidance

## Structure
```text
ai-video-production-assistant/
├── .codex-plugin/plugin.json
├── plugin.json
├── README.md
└── skills/continuous-production/SKILL.md
```

## Setup
Import the plugin using a compatible plugin host. Connect the Gemini and WAN integrations as needed. Verify current provider capabilities, quotas, costs and licensing. The Pollinations route may have changed; verify its current documentation before use. No API keys are included. Never commit credentials.

## Example
Create a 5-minute, 16:9, 2D anime horror film about Inunaki Village. Let me choose an image provider, show all images for review, and wait for explicit authorization before generating WAN videos.

## Workflow
1. Define the story and production constraints.
2. Select an image provider and create character references.
3. Generate and review boundary frames; reuse each scene's last frame as the next scene's first frame.
4. Obtain explicit approval of the exact image versions and permission to start WAN.
5. Generate authorized clips and deliver editing guidance.

## Limitations
This is a prompt-and-skill package, not a hosted generation service. Provider integrations, accessible frame URLs and compatible WAN tools are required for automation. Free providers may have watermarks, rate limits and limited reference support. Review commercial rights before publishing. No paid retries without authorization.

## Source
The continuous-production skill is in [skills/continuous-production/SKILL.md](skills/continuous-production/SKILL.md). See the [marketplace](../../README.md) for the repository overview.
