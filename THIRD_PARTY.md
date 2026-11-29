# Third-party skills

Vendored unmodified (except where noted) into `.claude/skills/`. Check upstream for updates.

| Skill(s) in `.claude/skills/` | Source | License | Use |
| --- | --- | --- | --- |
| `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`, `remotion-to-hyperframes`, `reverse-any-video`, `slideshow`, `style-sampling`, `figma` | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) `skills/` | Apache-2.0 | Render engine, CLI, effect registry, media tools, captions, grades, TTS |
| `motion-doctrine`, `cut-the-curve`, `seam-craft`, `oversized-cursor`, `captions-overlay` | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) `.claude/skills/` | Apache-2.0 | Motion law, seams, kinetic text, caption overlay |
| `video-use` (SKILL.md + `helpers/`), `manim-video` | [browser-use/video-use](https://github.com/browser-use/video-use) | MIT | Transcript-driven footage editing, math/algorithm animation |
| `hyperframes-motion-reel` (SKILL.md only) | [Sunwood-ai-labs/hyperframes-motion-reel-skill](https://github.com/Sunwood-ai-labs/hyperframes-motion-reel-skill) | MIT | Beat-synced showreel direction (written in Japanese) |

License texts: `third_party/licenses/`.

## Effects
Effects are not copied. The HyperFrames registry (about 100 MB: title cards, transitions, caption styles, charts, 3D code blocks, device mockups) installs per project on demand: `npx hyperframes catalog` and `npx hyperframes add <name>`.

## Evaluated and not vendored
- [remotion-dev/skills](https://github.com/remotion-dev/skills): good, but Remotion needs a paid company license for larger teams. Add it only if you hold one.
- [Liamrjohnston/remotion-motion-graphics-skill](https://github.com/Liamrjohnston/remotion-motion-graphics-skill) (MIT), [simpletibr/simplicio-remotion](https://github.com/simpletibr/simplicio-remotion) (Apache-2.0): Remotion-based, 20 MB+ of previews. Same license reason.
- Repos with no license file (e.g. antoniocostalopes/video-Kit, wilwaldon/Claude-Code-Video-Toolkit): cannot be redistributed.
