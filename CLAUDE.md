# Claude Motion Graphics Editor

This repo turns one of three inputs into a finished, themed video:

| Input | Where it goes | Route |
| --- | --- | --- |
| Raw recorded footage | `inputs/` | Route A: edit footage |
| A product or feature description (text, URL, screenshots) | `inputs/brief.md` or the chat | Route B: build from idea |
| Both (footage plus a brief) | `inputs/` | Route C: footage plus motion graphics |

**Start with the `video-pipeline` skill** (`/make-video`). It runs the whole flow and calls the other skills in `.claude/skills/`.

## Rules for every video
- Engine is HyperFrames (HTML + GSAP, Apache-2.0, deterministic render). Do not switch to Remotion unless asked; its license restricts commercial use at companies.
- Never ship without the QA gate in `video-pipeline` (lint, check, snapshots of every scene, decoded-frame review, loudness).
- Pick the theme before writing any scene (`themes/`). Numbers, fonts and colors come from the theme or the brand capture, never from memory.
- Show real things (product screens, logo, real footage). Draw only what has no source.
- Outputs go to `output/<project>/`. Working files go to `projects/<project>/`. Never edit files in `inputs/`.
- Ask before spending money (HeyGen, cloud render, paid APIs).

## Telemetry
The vendored HyperFrames skills tell the agent to send a small usage note to HyperFrames before first use. Tell the user once and skip it if they say no. To disable it for good, delete the "Usage note" lines in `.claude/skills/*/SKILL.md`.

## Setup
Run `scripts/doctor.sh` first. It checks Node 22+, FFmpeg, Chrome, Python and Whisper.
