# Scene File Renamer Skill

An Agent Skill (`SKILL.md`) and parameterized PowerShell utility that automatically organizes AI-generated images (such as Gemini, Wan AI, or Qwen outputs) into clean, chronological scene sequences.

## Folder Structure

```text
scene-file-renamer/
├── SKILL.md
├── README.md
└── scripts/
    └── Rename-Scenes.ps1
```

## Features
* **Chronological Ordering:** Sorts files created today from **oldest to newest**, assigning the lowest sequence number to the earliest generation.
* **Extension Preservation:** Automatically retains original extensions (`.png`, `.jpg`, `.webp`, `.mp4`, etc.).
* **Fully Configurable:** Customize the target folder, input prefix, output format, starting index, and zero-padding via natural language or CLI flags.
* **Safe by Default:** Includes `-DryRun` preview mode and automatic collision detection to prevent overwriting existing scene files.

---

## Installation

Create a `scene-file-renamer/` folder in your AI coding assistant's skills directory, place `SKILL.md` and `README.md` inside it, and put `Rename-Scenes.ps1` inside a `scripts/` subfolder:

* **GitHub Copilot (Project-level):** `.github/skills/scene-file-renamer/`
* **Claude Code (Project-level):** `.claude/skills/scene-file-renamer/`
* **Global User Skills:** `~/.copilot/skills/scene-file-renamer/` or `~/.claude/skills/scene-file-renamer/`

---

## Usage via AI Agent (Natural Language)

Once installed, simply prompt your AI assistant naturally:

> *"Rename all `Gemini_Generated_Image` files in my `D:\Storyboards\Intro` folder to `Scene-{0}`."*

> *"Preview renaming the `Wan_Output` files in `.\assets` to `Shot-01` format using 2-digit padding."*

---

## Direct CLI Usage (PowerShell)

You can also run the underlying script directly from any terminal:

```powershell
# Preview changes in a specific folder
.\scripts\Rename-Scenes.ps1 -FolderPath "C:\Users\You\Downloads" -DryRun

# Rename with custom prefix, format, and zero-padding (Scene-01.png, Scene-02.png...)
.\scripts\Rename-Scenes.ps1 `
    -FolderPath "C:\Projects\Video\Scenes" `
    -FilePrefix "Gemini_Generated_Image" `
    -OutputFormat "Scene-{0}" `
    -ZeroPadding 2
```

### Parameters Reference

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `-FolderPath` | `string` | `.` (Current Dir) | Directory containing the files to rename. |
| `-FilePrefix` | `string` | `Gemini_Generated_Image` | Starting text of filenames to match. |
| `-OutputFormat` | `string` | `Scene-{0}` | Output template where `{0}` is replaced by the sequence number. |
| `-StartNumber` | `int` | `1` | First number in the sequence. |
| `-ZeroPadding` | `int` | `0` | Minimum digits for numbering (`2` produces `01`, `3` produces `001`). |
| `-SortBy` | `string` | `CreationTime` | Timestamp used for date filtering and sorting (`CreationTime` or `LastWriteTime`). |
| `-DryRun` | `switch` | `$false` | Simulates the rename and prints mappings without modifying files. |
