# Viral Shorts Toolkit — Agent Skills Index

This repository provides **12 code-driven video production style skills** following the open Agent Skills (`SKILL.md`) standard. Every skill lives under `skills/<skill-name>/SKILL.md` and follows a shared 3-step workflow:

1. **Step 0 — Environment & Companion Skills Audit** (Node 18+, Python 3, `edge-tts`, FFmpeg, Chrome/Chromium, `yt-dlp`, plus companion skills: `rea-video`, `claude-video`, `threejs-skills`, `cinematic-skills`, `webapp-testing`).
2. **Step 1 — Reference Inspection & Style Bible Lock** (grounding visual grammar, pacing, typography, and sound in the reference videos; lock a reusable `STYLE_BLUEPRINT.md`).
3. **Step 2 — 5-Stage Production Pipeline** (always pause at **Stage 1** for aspect ratio, runtime where applicable, and topic/script confirmation before creating project files).

## Available Style Skills (`skills/`)

| Skill | Default Aspect | Style Summary |
| :--- | :--- | :--- |
| `3d-map-explainer` | `9:16` | Hybrid 3D satellite/relief maps, cobalt blueprint desks, die-cut stickers, 2D ink cutouts, shallow-DOF hero props |
| `all-answers-science` | `9:16` | Blueprint SVG/Canvas science paradox & logic puzzle explainers with live `tabular-nums` counters |
| `cgp-grey-style` | `16:9` | Deadpan infotainment essays with cartoon-comic host, flag-dressed nations, pull-down lecture screens & charts |
| `engineered-within-3d` | `9:16` | 3D mechanical engineering cutaway & exploded-view explainers with meshed gears and energy/fluid flow VFX |
| `fern-3d-documentary` | `16:9` | 3D noir investigative documentaries with atmospheric dioramas, tactical 3D maps & investigative HUDs |
| `minutephysics-explainer` | `16:9` | 2D whiteboard hand-drawn marker doodle explainers with live `stroke-dashoffset` drawing on warm paper |
| `paint-explainer` | `16:9` | MS-Paint comic & meme-face listicle videos with persistent white top entry banner and outlined callouts |
| `rick-clips-3d-explainer` | `9:16` | Hybrid 2D comic ink-outline figures inside hand-painted, contour-lined 3D Three.js worlds |
| `roblox-style-3d` | `9:16` | Blocky 3D character storytime videos with articulated rigs, swappable 2D faces & faction town sets |
| `vox-style-explainer` | `16:9` | Editorial mixed-media collage explainers with yellow highlighter swipes, animated charts, maps & citations |
| `zackd-films-explainer` | `9:16` | Clean stylized PBR/cutaway 3D visual explainers & physics simulations with tight 35–55s hooks |
| `zelva-parallax-story` | `9:16` | 2.5D hand-drawn ink-wash parallax storytelling with multi-plane Z-depth WebGL staging |

## Reusable Workflow Note

- When a user invokes a style skill, read `skills/<skill-name>/SKILL.md` completely and follow its stages in order.
- After locking a style once, update `STYLE_BLUEPRINT.md` with refinements that worked so subsequent videos reuse the tuned style directly.
- Original guide PDF: `docs/Viral Shorts Toolkit with Free DeepSeek.pdf`.
