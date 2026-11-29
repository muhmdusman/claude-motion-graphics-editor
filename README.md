# Claude Motion Graphics Editor

Give Claude Code raw footage, a product idea, or both. It plans, themes, builds, checks and renders the video.

```
inputs/ (footage, brief.md, screenshots)  ->  /make-video  ->  output/<project>/<project>.mp4
```

## Quick start
```bash
git clone https://github.com/muhmdusman/claude-motion-graphics-editor.git && cd claude-motion-graphics-editor
scripts/doctor.sh          # needs Node 22+, FFmpeg (Chrome is fetched by HyperFrames)
claude                     # Claude Code, run from this folder
```
Then:
- `/make-video inputs/demo.mp4 midnight-saas 9:16`   edit raw footage
- `/make-video "Launch video for our AI invoice scanner, dark, 45 s"`   build from an idea
- `/make-video https://yourproduct.com`   capture the brand and build from the site

## Pipeline
`Intake → Theme lock → Story and storyboard (you approve) → Assets (cuts, voice, music, product captures) → Build (HyperFrames + registry effects) → QA gate → Render`

The full procedure is `.claude/skills/video-pipeline/SKILL.md`. Quality bar: `playbooks/polish-checklist.md`.

## Layout
| Path | Purpose |
| --- | --- |
| `.claude/skills/` | Vendored skills and the `video-pipeline` master skill |
| `.claude/commands/make-video.md` | The `/make-video` entry point |
| `themes/` | Six theme presets plus brand capture from a URL |
| `scripts/` | `doctor.sh`, `new-project.sh`, `probe.sh`, `qa.sh` |
| `inputs/`, `projects/`, `output/` | Your footage, working projects, final renders (git-ignored) |
| `THIRD_PARTY.md` | Sources and licenses of every vendored skill |

## Notes
- Engine: HyperFrames (HTML + GSAP, Apache-2.0), chosen over Remotion to avoid its commercial license limits.
- Footage transcription is local by default (`npx hyperframes transcribe`). An ElevenLabs key is only for the video-use Scribe path.
- The HyperFrames skills ask to send a small usage note; the agent will tell you and you can say no (see `CLAUDE.md`).
- Status: scaffolded from the upstream skills. Run one real video end to end and tune the themes to your taste.
