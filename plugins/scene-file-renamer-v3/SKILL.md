---
name: scene-file-renamer
description: Batch-rename today's prefixed files chronologically (e.g. Scene-1).
disable-model-invocation: true
---

Execute directly (do not read script):
`powershell -NoProfile -ExecutionPolicy Bypass -File "<skill-dir>/scripts/Rename-Scenes.ps1" [-Path <dir>] [-Prefix <str>] [-Fmt <str>] [-Start <int>] [-Pad <int>] [-Sort CreationTime|LastWriteTime] [-DryRun] [-Detailed]`
Omit unspecified flags. Return stdout as-is.
