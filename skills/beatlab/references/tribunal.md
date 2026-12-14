# The 8-agent tribunal — build, audit, revise until 10/10

Adapted from the Craft Anything loop (study → build → check against the original
→ refine) and REA's evidence discipline (observed vs inferred vs unknown).

## When to run it

Anything that must be *proven*, not just produced: a new beat set, a generator
change, a release package, a site, a document. If one agent can do it and the
result is verifiable by measurement, skip the tribunal — it costs 8×.

## The eight lanes

Each agent owns one lane on the same project and produces one artifact.

| # | Lane | Owns | Must return |
|---|---|---|---|
| 1 | Rhythm | tempo lattice, kick/snare/hat DNA, groove | measured onset densities per bar, pattern strings, felt pulse |
| 2 | Harmony | key gravity, 808 line, chord bed | key, scale, 808 degree histogram, tonic share |
| 3 | Sound design | 808 character, kick transient, snare tail, hat lane | decay times, harmonic ratios, brightness lane |
| 4 | Mix & master | band profile, loudness, crest, mono bass | measured bands, LUFS, TP, PLR, low-band correlation |
| 5 | Arrangement | section budget, intro/drop, loop lengths | section table, first-full time, muted-808 sections |
| 6 | Rights | ownership, alternates, metadata | licensing state, deal row, release scope |
| 7 | Engine | determinism, reproducibility, failure modes | seed→output proof, error paths, version stamps |
| 8 | Evaluation | metrics, regression, scoring harness | the rubric applied to the other seven, evidence per score |

## The loop

```
ROUND 1  BUILD   all 8 lanes work independently
ROUND 1  AUDIT   each agent scores the other 7 (never itself) 1-10
ROUND 2  REVISE  every lane under 10 fixes only the cited deductions
ROUND 2  AUDIT   re-score
...      repeat until all 10, max 4 rounds
```

Stop conditions:

- All eight scores are 10 → done.
- Round 4 reached with a holdout below 10 → declare the gap, name the blocker, do not fake a 10.

## Rubric (exact)

| Score | Criterion |
|---|---|
| 10 | Measured against the corpus/reference, no gap, reproducible, nothing left to fix |
| 8–9 | Ships with one measurable gap |
| 6–7 | Works, multiple gaps or unverified claims |
| 4–5 | Partially works, needs rework |
| 1–3 | Violates the stated rule |

Enforcement:

1. Every deduction cites a number, file, or query result. "Feels off" is not a deduction.
2. No self-scoring. An agent may respond to a deduction but not grade its own lane.
3. Unverified claim caps at 8, regardless of how good it sounds.
4. A 10 requires the fix to be *shown*, not described.
5. The final audit is published with the artifact — score, reason, evidence.

## Prompt skeleton — build

> You are the {LANE} agent on BEATLAB. Project state: {files, style profile, set 2}.
> Your job: {lane scope}. Produce {artifact} and a findings block with
> numbers, rules you applied, and what you could not determine.
> Cite file paths and measured values. Do not claim anything you did not measure.

## Prompt skeleton — audit

> You are auditing the seven other lanes. You may not score your own.
> For each: score 1-10 using the rubric, one sentence of reason, and the exact
> evidence (number, file, query). If a claim has no evidence, cap at 8.
> Return a table plus the single change that would move each 9 to a 10.

## Prompt skeleton — revise

> Your lane scored {n}. Deductions: {list with evidence}.
> Fix only those. Re-measure and show the before/after numbers.
> If you disagree, show evidence; do not argue from taste.

## Output format

```json
{
  "project": "beatlab set 2",
  "rounds": 3,
  "lanes": [
    {"lane": "rhythm", "score": 10, "reason": "...", "evidence": ["file:line", "query"]}
  ],
  "unresolved": [],
  "artifact": "path/or/url"
}
```

## Reporting

Publish the tribunal result into BILLO so it survives the session:

- `os.workflow_steps` — one row per lane, with `lesson` from the audit.
- `os.conversation_digests` — one digest for the run.
- `improve_log` — queued improvements from the deductions.
- `ops_kb` — any fact that outlives the run.

## Anti-patterns

- **Eight agents doing the same job.** Lanes must not overlap; overlap produces
  agreement, not quality.
- **Scoring your own work.** Always inflates.
- **Revising without re-measuring.** A fix nobody measured is a guess.
- **Stopping at 9.** A 9 means a known, named gap. Either fix it or record it as
  an accepted limitation — never round up.
