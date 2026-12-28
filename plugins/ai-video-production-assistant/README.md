# AI Video Production Assistant

Version 0.3.0: continuous film production with selectable image providers and mandatory human approval before WAN.

## Usage
Invoke the assistant with a story, style, duration and aspect ratio. It asks whether to use Gemini or the free Pollinations alternative unless you already specify one. Manual image uploads are also supported. Example: “Create a 5-minute 16:9 anime horror film using free image generation. Wait for my approval before WAN.”

## Providers
Gemini requires a connected Gemini integration and available API quota. Nano Banana model and reference support depend on the tool. Pollinations Classic is a third-party text-to-image endpoint; verify current availability and terms. Its documented free route has rate limits, limited resolution and a watermark, and does not guarantee reference conditioning. It is not a replacement for reference-based consistency. For final scenes, manual generation in the Gemini web app and uploading approved images is another option. The assistant must check available tools, disclose limitations and never silently switch to paid services.

## Setup
Connect Gemini and WAN integrations as needed. Free alternative requires an available permitted web retrieval tool that can save image bytes; a skill alone does not supply a server or API connector. If unavailable, use manual uploads. WAN 2.7 first/last frame support and accessible image URLs are required for automated video generation. Never commit credentials.

## Continuity and approval
S01 uses F0/F1; S02 uses F1/F2. Shared boundaries use identical assets. Review exact versions; explicit approval and permission to start are required before WAN. Changes invalidate affected approvals. Keep a ledger for resuming work. Costs and retries require authorization.

## Files
- plugin.json and .codex-plugin/plugin.json: manifests
- skills/continuous-production/SKILL.md: workflow

This is an instruction-driven plugin, not a hosted image service. Provider availability, rights, storage and quality must be verified at runtime. Clips may require external editing.
