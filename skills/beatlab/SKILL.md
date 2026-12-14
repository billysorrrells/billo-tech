---
name: beatlab
description: Generate Memphis / Three 6 Mafia / Pimp C style 808 beats from a plain-English brief through BILLO, and run the 8-agent tribunal that audits and revises until every agent scores 10/10. Use when asked to make a beat, run the beat studio, study the Fundraisers catalog, produce a clearance-safe alternate, or run a multi-agent quality tribunal on any artifact.
---

# BEATLAB

A style engine, a renderer, a BILLO API, and a tribunal. Built from a 32-record
study of **youtube.com/c/FundraisersProductions** (owned outright by BSE LLC since
2026-12-14).

## Fastest path — the button

```bash
curl -s -X POST "https://hnzekejoaamsnmtqtwie.supabase.co/rest/v1/rpc/beatlab_generate" \
  -H "apikey: $(python3 -c "import json,os;print(json.load(open(os.path.expanduser('~/.billo/supabase.json')))['anon_key'])")" \
  -H "Content-Type: application/json" \
  -d '{"p_description":"dark menacing memphis beat with creepy guitar, 143 bpm"}'
# -> {"id":"<uuid>","status":"queued"}
```

Poll `beatlab_status(p_id)` until `status=done`. A LaunchAgent worker renders in
~10-20s, masters to -10 LUFS / -0.9 dBTP at 24-bit/48k, uploads to Drive.

Local equivalents:

```bash
cd ~/fundraisers
.venv/bin/python -m beatlab.generate "dark memphis beat 143 bpm" --out renders
.venv/bin/python -m beatlab.worker --once
.venv/bin/python -m beatlab.api 8787     # POST /generate
```

## The style is locked — do not improvise

| Rule | Value |
|---|---|
| Tempo | 3:2 lattice only: 132.5 / 136 / 139.7 / 143.6 / 147.7 / 152, or ×2/3 (~88–101). **Never 102–132.** |
| Mode | Natural minor only. No harmonic minor, Mixolydian, b2, blues b5, modulation. |
| Key gravity | F 28%, E 16%, F# 12.5%, D 12.5%, C# 9.4%, D# 9.4%, C 9.4%, G 3.1% |
| 808 | +4.1 dB RMS over the drum bus; root 35–50 Hz; glide index ~0.070; vocabulary {1,b3,5,b7,b6,2,4} |
| Loop | 2 or 4 bars, never 1 or 8; texture change every 4–5 bars |
| Section budget | ~47% full / 25% low / 16.5% mid / 11% drop-out |
| Mix | sub .709 / low .166 / mid .073 / high .034 / air .006; mono below 250 Hz |
| Master | −10 LUFS, true peak −0.9 dBTP, 24-bit/48k |

Full DNA and the 18 tribunal rules: `references/style-dna.md`.

## Rights

Catalog owned by BSE LLC (deal recorded 2026-12-14). Generator output is
**releasable product**, not study material. Check live:

```sql
select * from beatlab.rights_board;
-- owned_tracks 32 · flagged_sample_flips 12 · alternates_rendered 12 · deals_recorded 1
```

## The 8-agent tribunal (quality loop to 10/10)

Use when something must be *proven* good, not just produced.

**Jobs (one agent each, same project, different lane):**

1. **Rhythm** — tempo lattice, kick/snare/hat DNA, groove feel
2. **Harmony** — key gravity, 808 movement, chord bed
3. **Sound design** — 808 character, kick transient, snare tail, hat lane
4. **Mix & master** — band profile, loudness, crest, mono bass
5. **Arrangement** — section budget, intro/drop timing, loop lengths
6. **Rights & release** — ownership, alternates, metadata
7. **Engine & code** — reproducibility, determinism, failure modes
8. **Evaluation** — metrics, regression, the scoring harness

**Loop:**

```
Build  → each agent produces its artifact + findings
Audit  → every agent scores every other agent's work 1-10 with a reason
Revise → agents below 10 fix the specific deductions
Repeat → until every score is 10, max 4 rounds
```

**Scoring rubric** (use exactly):

| Score | Meaning |
|---|---|
| 10 | Measured against the corpus, no gap; reproducible; nothing to fix |
| 8–9 | Ships, but one measurable gap |
| 6–7 | Works, multiple gaps or unverified claims |
| 4–5 | Partially works, needs rework |
| 1–3 | Does not meet the stated rule |

Deductions must cite a number or a file, not an opinion. An agent may not score
its own lane. Any claim without evidence caps at 8.

Full protocol, prompts and report format: `references/tribunal.md`.

## BILLO wiring

| Surface | Call |
|---|---|
| Generate | `beatlab_generate(description)` |
| Status | `beatlab_status(id)` |
| Style | `beatlab_style()` |
| Catalog | `beatlab_catalog()` |
| Board (Billy only) | `beatlab_board()` |
| Board (token) | `beatlab_board_admin(token)` |
| Health | worker heartbeat < 90s ⇒ online |

Session logging contract (every agent should do this): `os_log_ingest(token, session, msgs, steps, digest, events)`.
Reference implementation: the BEATLAB session — 42 messages, 11 steps, 1 digest, 1,371 events under `beatlab-fundraisers-2026-12-11`.

## Files

- Engine: `/Users/billysorrells/fundraisers/beatlab/` (engine, spec, generate, worker, api, clear, archive)
- Study: `stylepack/style_profile.json`, `study_digest.md`, `fidelity_report.json`
- Renders: `renders/` (set 1), `renders/set2/` (set 2), `renders/clear/` (alternates)
- Logs: `logs/` + Drive `61_BEAT_LAB — FUNDRAISERS STYLE PACK`

## Rules for agents using this skill

1. Read `references/style-dna.md` before changing any style constant.
2. Never delete stems or renders — archive to Drive (`audio-work-preservation`).
3. Every render reports its measured bands; trust the measurement over the ear.
4. Producing output is not done. Done = produced **and** audited.
