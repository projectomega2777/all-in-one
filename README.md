# Viral Shorts Toolkit — All-in-One Agent Skills

12 self-contained, code-driven video production style skills packaged for **OpenCode**, **Antigravity**, **Codex**, and **Claude Code** using the open **Agent Skills (`SKILL.md`)** standard.

Original toolkit guide (by Azou): [`docs/Viral Shorts Toolkit with Free DeepSeek.pdf`](docs/Viral%20Shorts%20Toolkit%20with%20Free%20DeepSeek.pdf)

> **Naming normalization:** All 12 skill folders and YAML `name:` fields use strict lowercase kebab-case (`^[a-z0-9]+(-[a-z0-9]+)*$`) for full compatibility across OpenCode, Antigravity, Codex, Claude Code, and `npx skills`.

---

## Included Skills (12)

| Skill | Default Aspect | Tech Stack | Style |
| :--- | :---: | :--- | :--- |
| [`3d-map-explainer`](skills/3d-map-explainer/SKILL.md) | `9:16` | Vite + Canvas/SVG/WebGL + `edge-tts` + FFmpeg | Hybrid 3D satellite/relief maps on cobalt blueprint desks, die-cut stickers, 2D ink cutouts & shallow-DOF hero props |
| [`all-answers-science`](skills/all-answers-science/SKILL.md) | `9:16` | Vite + SVG/Canvas/Three.js + `edge-tts` + FFmpeg | Blueprint science paradox & logic puzzle explainers with live `tabular-nums` counters |
| [`cgp-grey-style`](skills/cgp-grey-style/SKILL.md) | `16:9` | Vite + SVG/Canvas + `edge-tts` + FFmpeg | Deadpan infotainment essays with cartoon-comic host, flag-dressed nations, pull-down lecture screens & charts |
| [`engineered-within-3d`](skills/engineered-within-3d/SKILL.md) | `9:16` | Three.js + Vite + `edge-tts` + FFmpeg | 3D mechanical engineering cutaway & exploded-view explainers with meshed gears & energy-flow VFX |
| [`fern-3d-documentary`](skills/fern-3d-documentary/SKILL.md) | `16:9` | Three.js + Vite + `edge-tts` + FFmpeg | 3D noir investigative documentaries with atmospheric dioramas, tactical 3D maps & HUD overlays |
| [`minutephysics-explainer`](skills/minutephysics-explainer/SKILL.md) | `16:9` | Vite + SVG + `edge-tts` + FFmpeg | 2D whiteboard hand-drawn marker doodle explainers with live `stroke-dashoffset` drawing on warm paper |
| [`paint-explainer`](skills/paint-explainer/SKILL.md) | `16:9` | Vite + SVG/Canvas + `edge-tts` + FFmpeg | MS-Paint comic & meme-face listicle videos with persistent white top entry banner & bold outlined callouts |
| [`rick-clips-3d-explainer`](skills/rick-clips-3d-explainer/SKILL.md) | `9:16` | Three.js + Vite + `edge-tts` + FFmpeg | Hybrid 2D ink-outline comic figures inside hand-painted, contour-lined 3D worlds |
| [`roblox-style-3d`](skills/roblox-style-3d/SKILL.md) | `9:16` | Three.js + Vite + `edge-tts` + FFmpeg | Blocky 3D character storytime videos with articulated rigs, swappable 2D faces & faction town sets |
| [`vox-style-explainer`](skills/vox-style-explainer/SKILL.md) | `16:9` | Vite + HTML/SVG/Canvas/Three.js + `edge-tts` + FFmpeg | Editorial mixed-media collage explainers with yellow highlighter swipes, animated charts, maps & citations |
| [`zackd-films-explainer`](skills/zackd-films-explainer/SKILL.md) | `9:16` | Three.js + Vite + `edge-tts` + FFmpeg | Clean stylized PBR/cutaway 3D visual explainers & physics simulations with tight 35–55s hooks |
| [`zelva-parallax-story`](skills/zelva-parallax-story/SKILL.md) | `9:16` | Vite + Three.js + `edge-tts` + FFmpeg | 2.5D hand-drawn ink-wash parallax storytelling with multi-plane Z-depth WebGL staging |

---

## Install

### Option 1: `npx skills` (universal)

```bash
npx skills add projectomega2777/all-in-one
```

### Option 2: Clone & Run Installer Script

```bash
git clone https://github.com/projectomega2777/all-in-one.git
cd all-in-one
```

**Windows (PowerShell):**
```powershell
# Install globally for all 4 agents (OpenCode, Antigravity, Codex, Claude Code)
./install.ps1 -Agent all -Scope global

# Or target a single agent / project workspace
./install.ps1 -Agent opencode -Scope project -TargetDir "C:\path\to\workspace"
./install.ps1 -Agent antigravity -Scope global
./install.ps1 -Agent codex -Scope global
./install.ps1 -Agent claude -Scope global
```

**macOS / Linux (Bash):**
```bash
chmod +x install.sh

# Install globally for all 4 agents
./install.sh --agent all --scope global

# Or target a single agent / project workspace
./install.sh --agent opencode --scope project --target /path/to/workspace
./install.sh --agent antigravity --scope global
./install.sh --agent codex --scope global
./install.sh --agent claude --scope global
```

### Option 3: Manual Skill Paths

Copy the folders inside `skills/` to the matching discovery directory:

| Agent | Project Path | Global Path |
| :--- | :--- | :--- |
| **OpenCode** | `.opencode/skills/` *(also reads `.agents/skills/` & `opencode.json`)* | `~/.config/opencode/skills/` |
| **Antigravity** | `.agents/skills/` *(auto-configured via `.agents/skills.json` here)* | `~/.gemini/config/skills/` |
| **Codex** | `.agents/skills/` | `~/.agents/skills/` |
| **Claude Code** | `.claude/skills/` | `~/.claude/skills/` |

---

## How Every Skill Works

Every skill runs the same 3-step pipeline:

1. **Step 0 — Environment & Companion Skills Audit**: Checks Node.js 18+, Python 3, `edge-tts`, FFmpeg, Chrome/Chromium, and `yt-dlp`, plus companion skills (`rea-video`, `claude-video`, `threejs-skills`, `cinematic-skills`, `webapp-testing`).
2. **Step 1 — Reference Inspection & Style Bible Lock**: Studies the listed reference videos frame by frame to lock visual grammar, pacing, typography, lighting, and sound rules.
3. **Step 2 — 5-Stage Production**:
   - **Stage 1:** Format, aspect ratio, runtime (where applicable), and topic pitch or custom script *(waits for confirmation before creating files)*
   - **Stage 2:** Beat sheet, `edge-tts` voiceover, word-level `WordBoundary` timestamps (`timings.json`), and `-14 LUFS` sound design
   - **Stage 3:** Self-contained Vite visual engine with deterministic `DirectorTimeline`
   - **Stage 4:** Headless Chrome screenshot QA, forward/reverse seek check, and zero console/WebGL errors
   - **Stage 5:** Final 30 fps (or 60 fps) capture, FFmpeg H.264/AAC MP4 muxing, loudness/stream verification, and handoff

---

## Quick-Start Workflow (from the PDF Guide)

1. **Get OpenCode** (`https://opencode.ai`) → **Connect provider → OpenCode Console** → sign in and pick **Personal**.
2. **Pick the Free Model** in **Models → OpenCode Free**: `DeepSeek V4.1 Flash 1214 Free` (or use any capable model in Antigravity, Codex, or Claude Code).
3. **Set up your workspace** with `skills/`, `script.md`, and `voice.mp3`.
4. **First video (one prompt):**
   ```text
   Make a video using the 3d-map-explainer skill.
   ```
   Start with a **15–30 second test** run. Pick `9:16 Vertical 1080×1920` (or `16:9` / `1:1`) and pick a pitch or paste your own script. This generates `STYLE_BLUEPRINT.md`.
5. **Every video after — `@` the blueprint:**
   ```text
   Make a video using the 3d-map-explainer style @[STYLE_BLUEPRINT.md], with this script @[your script] and this voiceover @[your voice].
   ```
6. **Edit by talking** (pure code renders cheaply):
   ```text
   Remove unnecessary text and subheadings.
   Add a sound effect when the number jumps.
   ```
7. **Save what worked into the blueprint:**
   ```text
   Update @[STYLE_BLUEPRINT.md] with the optimizations above and the successful experiences we can reuse.
   ```

---

## Repository Structure

```text
all-in-one/
├── .agents/
│   └── skills.json              # Antigravity auto-discovery -> skills/
├── docs/
│   └── Viral Shorts Toolkit with Free DeepSeek.pdf
├── skills/                      # 12 canonical Agent Skills (kebab-case)
│   ├── 3d-map-explainer/SKILL.md
│   ├── all-answers-science/SKILL.md
│   ├── cgp-grey-style/SKILL.md
│   ├── engineered-within-3d/SKILL.md
│   ├── fern-3d-documentary/SKILL.md
│   ├── minutephysics-explainer/SKILL.md
│   ├── paint-explainer/SKILL.md
│   ├── rick-clips-3d-explainer/SKILL.md
│   ├── roblox-style-3d/SKILL.md
│   ├── vox-style-explainer/SKILL.md
│   ├── zackd-films-explainer/SKILL.md
│   └── zelva-parallax-story/SKILL.md
├── AGENTS.md                    # Cross-agent index
├── CLAUDE.md                    # Claude Code pointer
├── opencode.json                # OpenCode auto-discovery -> ./skills
├── install.ps1                  # Windows installer (all 4 agents)
├── install.sh                   # macOS/Linux installer (all 4 agents)
└── README.md
```
