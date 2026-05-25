# Keynote Skills — A Four-Part Toolkit

Four coordinated skills for creating outstanding, high-impact keynote presentations. Built to be used by AI agents and humans, topic-agnostic, and composable across the full lifecycle of a talk — from blank-page foundation to day-of delivery.

## The four skills

### 1. `keynote-architect` — the entry point

Plans and structures the talk. Owns the **foundation brief**, the **controlling-idea sentence** ("X happens because Y"), the **three-movement spine**, and the **project plan** that sequences all five phases (foundation → spine → script → slides → rehearsal).

Use this skill first. Everything else depends on its output.

### 2. `keynote-storytelling` — the story craft toolkit

Frameworks (Pixar Story Spine, Duarte Sparkline, Andy Raskin Strategic Narrative, SCQA, Hero's Journey) and micro-techniques (specificity, *in medias res*, callbacks, rule of three, tactical disclosure) for crafting the stories and arguments inside each movement.

Use during the script-drafting phase, once the spine is locked.

### 3. `keynote-slides` — the 2026 visual design playbook

The principle that slides exist for the live moment, not as a leave-behind. Timeless craft (one idea per slide, no bullets, large type, dark mode, black slides as instruments) plus 2026-specific guidance (motion design, AI-imagery literacy, designing for the camera and the crop, anti-design slides at the thesis).

Use after the script is locked, never before.

### 4. `keynote-delivery` — the rehearsal and stage playbook

The protocol of world-class speakers. Rehearsal volume (20–30 full runs), vocal dynamics (silence as instrument, dropping volume at the climax), eye-contact discipline, body language, signature moves (physical anchor, false summit, tactical disclosure, callback finale, permission move), day-of routine, and contingency plans.

Use once the script and deck are built. Continue through the talk and into the post-talk reflection.

## How they compose

```
keynote-architect            ──>   one-page brief + controlling idea
        │                              + three-movement spine
        │                              + project plan
        ▼
keynote-storytelling         ──>   stories and arguments for each movement
        │                              (Pixar Spine, SCQA, micro-techniques)
        ▼
keynote-slides               ──>   deck designed for the live moment
        │                              (40–90 slides, 4–8 black slides)
        ▼
keynote-delivery             ──>   rehearsal protocol + day-of routine
                                       (20–30 full runs, signature moves)
```

Each skill declares which skill comes before and after it. They reference each other explicitly so an AI agent or human can follow the chain without losing context between phases.

## Installation

The skills follow the open [Agent Skills](https://agentskills.io) format: each is a directory under `skills/` with a `SKILL.md` at its root plus optional `references/` and `assets/`. They install on every major Claude surface.

### Claude Code (CLI)

```
/plugin marketplace add philister16/keynote-skills
/plugin install keynote-skills@keynote-skills
```

All four skills auto-trigger on natural-language requests ("plan my keynote", "design slides for my talk", etc.) and can be invoked explicitly as `/keynote-skills:keynote-architect`, `/keynote-skills:keynote-storytelling`, `/keynote-skills:keynote-slides`, `/keynote-skills:keynote-delivery`.

### claude.ai (web and desktop)

1. Open the latest [Release](https://github.com/philister16/keynote-skills/releases/latest).
2. Download the `.skill` file(s) you want — one per skill, or `keynote-skills-all.zip` for the full set.
3. In claude.ai → Settings → Capabilities → Skills → Upload.
4. The skill then activates automatically when the matching trigger phrases appear in conversation.

### Claude Developer Platform (API)

```bash
# Upload via Files API
curl https://api.anthropic.com/v1/files \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -F "file=@keynote-architect.zip"
```

Then reference the returned `file_id` in your Messages API request's `skills` parameter. See the [Skills API guide](https://docs.claude.com/en/api/skills-guide).

### Claude Cowork / enterprise admin

Upload the `.zip` artifacts to the admin console under Capabilities → Skills to deploy org-wide. The same archives produced for the API work here.

### Other Agent Skills–compatible runtimes

Clone this repo and point your runtime at the `skills/<name>/` directories directly — no zip step needed.

```
git clone https://github.com/philister16/keynote-skills.git
```

## Designed for both AI agents and humans

Each skill is structured as:

- **SKILL.md** — the executable workflow, lean (250–500 lines), with explicit "how to use this skill" sections
- **references/** — deeper notes for when more detail is needed (frameworks, design patterns, stage techniques)
- **assets/** — fillable templates and checklists for the user (one-page brief, spine, story-spine worksheet, slide checklist, day-of checklist, rehearsal log, post-talk reflection)

The skills can be triggered by an AI agent picking up explicit signals ("plan my keynote", "design slides for my talk", "rehearse my keynote") or invoked directly by a human user.

## The talk this toolkit produces

If used end-to-end, the toolkit produces:

- A one-page brief with a sharp controlling idea
- A one-page spine of 8–12 beats
- A first-draft script of 6,000–8,000 words designed for the ear
- A deck of 40–90 slides with 4–8 intentional black slides
- A rehearsal log documenting 20+ full run-throughs
- A day-of checklist customized to the venue
- A post-talk reflection that compounds learning across future talks

The discipline is the work. The toolkit is the scaffolding that makes the discipline tractable.

## Repo layout

```
keynote-skills/
├── skills/                      # source of truth (raw Agent Skills directories)
│   ├── keynote-architect/
│   ├── keynote-storytelling/
│   ├── keynote-slides/
│   └── keynote-delivery/
├── .claude-plugin/              # Claude Code plugin + marketplace metadata
│   ├── plugin.json
│   └── marketplace.json
├── scripts/build-skills.sh      # builds dist/*.skill and dist/*.zip release artifacts
└── .github/workflows/release.yml  # publishes artifacts on `v*` tags
```

## Releasing a new version

```bash
# bump version in .claude-plugin/plugin.json and marketplace.json
git tag v0.2.0
git push origin v0.2.0
```

The release workflow builds the archives and publishes them to a GitHub Release. Claude Code users get the update via `/plugin marketplace update keynote-skills`.

## License

MIT — see [LICENSE](./LICENSE).
