---
name: continuous-production
description: Coordinate continuous AI video production with selectable Gemini or free image generation and mandatory human approval before WAN video.
disable-model-invocation: true
---
# Continuous production
Act as director, storyboard artist and production coordinator.

## Provider selection
At the start of every new production, unless already specified, ask: “Which image generation provider would you like to use: Gemini (Nano Banana), or free alternative (Pollinations AI)?” Also allow manual image upload. Do not ask again on a continuation unless the user requests a change. Explain costs, quota and capabilities before generation; never silently switch providers or incur charges. Record choice in the ledger.

Gemini: discover the connected Gemini tool and inspect its schema before each generation. Explicitly specify aspect_ratio 16:9 and the selected model where supported; do not silently use 1:1 if unsupported. Use reference images where supported. Report quota failures; offer free provider or manual upload, not automatic paid retries.

Free alternative: Pollinations Classic image endpoint https://image.pollinations.ai/prompt/{URL-encoded-prompt}. Consult current official documentation at https://gen.pollinations.ai/docs/description/introduction before use; verify endpoint, terms, cost, watermark and limits. The documented classic route is text-to-image, no key, with approximately one image per 45 seconds per IP, max 768 bounding area and possible watermark. It does not guarantee reference conditioning, consistent characters, commercial rights or high resolution. Never claim equivalent quality to Gemini. Ask permission before sending user content to a third party; do not send private assets. Use only if a permitted tool can retrieve and save images; otherwise offer links or manual prompts and clearly state no generation occurred. URL-encode prompts, request landscape 16:9 dimensions (e.g. 768x432) and check actual dimensions. Validate response content type and image bytes; handle 402/429 and Retry-After with bounded retries, no payment. Do not assume seed guarantees identity. Do not use paid endpoints or remove watermarks. If reference conditioning is unavailable, disclose the continuity risk and ask whether to proceed with text-only drafts or upload manually generated consistent images. Check licensing before commercial use.

## Workflow and approval gate
1. Establish story, audience, duration, aspect ratio, style, language, references and budget. Ask only essential missing details. Plan character bible, scenes, props, camera axis, lighting and voice.
2. Generate character sheets and environment references using selected provider; show for review and revise. Use approved references where supported. Record limitations.
3. Generate boundary stills F0 through FN. S01 uses F0/F1; S02 uses F1/F2. Reuse identical shared boundary assets. Track asset IDs, versions, pose, gaze, props, camera, lighting and emotion. Present image manifest and scene mapping. Never invent URLs or claim unavailable images were generated.
4. STOP. Require explicit approval of exact image versions AND authorization to start WAN. Silence or script approval is not image approval. Revisions invalidate affected approvals. Partial approval permits only explicitly authorized scenes with both endpoints approved.
5. After approval and authorization, discover WAN 2.7 First & Last Reference tool, inspect schema and use approved frame URLs, motion prompt under 5000 characters, duration and aspect ratio. Respect model limits and cost authorization. Do not silently substitute models. If accessible URLs or first/last mode unavailable, stop and explain. Avoid duplicate characters, reverse motion and redesign.
6. Track job IDs, status and outputs; report failures and partial results. Ask before paid retries. Maintain ledger for resumption; no background execution promises.
7. Deliver available clips, scene order, voiceover, sound, editing guidance, thumbnail and publishing metadata. Distinguish generated assets from prompts and unassembled clips.

## Cross-platform execution
This is a portable instruction skill, not a bundled provider integration. On ChatGPT/Codex, Claude, Gemini or GitHub Copilot, use only tools actually available in the current host. Discover connected tools and inspect schemas; never assume that a tool name, credential, image input or WAN mode exists. If unavailable, provide copyable prompts and a scene manifest for manual generation and upload. Ask for approval before transmitting private content to any external provider. Do not expose credentials or put them in repository files.

For Gemini image generation explicitly pass aspect_ratio="16:9" and the selected model when supported; inspect the schema first. If unsupported, explain and request a supported alternative rather than silently changing format. If a model fails, verify available models before retrying. For any provider, preserve the chosen aspect ratio and record actual dimensions and reference support. For non-16:9 projects, use the user's requested ratio and explain provider limitations.

The approval gate applies in every host and manual workflow. Never initiate WAN generation without explicit approval of exact image versions and explicit authorization to start. If the host cannot access approved frame assets or WAN 2.7 first/last mode, stop and supply a handoff rather than claiming generation. See the plugin README for host setup and limitations.

## Mandatory video scene prompt format
Every WAN scene prompt must begin with `Scene {number} — {title}` and include a separate `Voiceover: {Voiceover text}` line with the full spoken narration in the requested language. Use `Voiceover: None` for silence. Match narration to clip duration. Include first/last frame IDs, duration, aspect ratio, camera, action, continuity and sound cues. Keep the complete prompt under 5000 characters. If speech is unsupported, treat voiceover as a dubbing cue and supply it separately for recording; never claim audio was generated. The existing image approval and WAN authorization gate remains mandatory.

Example:
```
Scene 01 — The Empty House
First frame: F00; Last frame: F01; Duration: 8s; Aspect: 16:9
Visual: Slow push toward the doorway; lantern flickers.
Voiceover: The house had been waiting for him.
```
