# Style DNA — Fundraisers Productions (measured, 32 records)

Source: 32 records, 91 minutes, 192 stems (htdemucs_6s), per-track forensics in
`/Users/billysorrells/fundraisers/analysis/`, digest in `stylepack/study_digest.md`,
agent findings in `stylepack/agents_synthesis.json`, active profile in
`stylepack/style_profile.json` (v1.2) and `beatlab.style_profile`.

## Tempo

One groove family on a 3:2 lattice.

- High rungs: **132.5, 136.0, 139.7, 143.6, 147.7, 152.0** (+161.5 rare)
- Low rungs: high × 2/3 → **88.3, 90.7, 93.1, 95.7, 98.5, 101.3**
- **Excluded: 102–132 BPM.** Zero records in the catalog live there.
- Label BPM is the 16th grid, not the felt pulse. Feels: x1 uptempo, x2/3 slow pocket, x1/2 half-time.
- Only 1 of 32 records is true 2:1 half-time — do not treat half-time as the default.

## Key and mode

- Tonic distribution: F 28.1%, E 15.6%, F# 12.5%, D 12.5%, C# 9.4%, D# 9.4%, C 9.4%, G 3.1%.
- Pick the key so the 808 root lands **35–50 Hz** (median 41.2 Hz). Root octave = MIDI 24–31.
- Minor 59% / major 41%. Minor = Aeolian only. Major = Ionian only.
- Forbidden: harmonic minor (leading tone 5.6%), Mixolydian, Phrygian b2 (proved chroma smear, r=+0.81), blues b5, any modulation.

## 808

- +4.1 dB RMS above the whole drum bus (27/32 tracks).
- 71–78% of total power below 80 Hz.
- Fundamental median 42.6 Hz; register MIDI 23.8–34.2; movement span median 13.7 semitones.
- Glide index 0.070, constant across tempo.
- Vocabulary minor: {1, b3, 5, b7, b6, 2, 4}; major: {1, 5, 2, 3, 6, 7}. Tonic ≥30% of note-time (≥50% in major).
- Saturation default: mild odd-harmonic soft clip, h3 ≈ −18 dB. Driven 808s are a minority variant.

## Drums

- Kick ~3 onsets/bar, beat 1 occupied essentially always; tuned 55–65 Hz (median 59.2), −6 dB by 25 ms, −12 dB by 46 ms.
- Snare/clap ~5 onsets/bar; stack ~1 in 3 kicks; bright body (centroid 2807 Hz) with a real tail ~−4 dB at 90–260 ms.
- Hats: fast cluster ~4.4/bar, slow ~2.1/bar; 18× brightness range across the catalog — pick a lane per track.
- Dotted-quarter kick variant: steps 0,6,12 then 2,8,14 (the 3:2 cross-rhythm).

## Arrangement

- Loop unit 2 bars (17/32) or 4 bars (14/32). Never 1, never 8.
- Texture change every 4–5 bars; ~22 section boundaries per track.
- Budget: full 47.1%, low 25.2%, mid 16.5%, drop-out 11.2%.
- Intro ~4 bars; first full at ~28 s (~17% in); 32/32 reach full.
- The ~11 dB swing comes from **muting the 808 in low sections**, not fader rides.

## Mix and master

- Power budget: sub .709 / low .166 / mid .073 / high .034 / air .006 (median). Corpus mean .694/.181/.078/.037/.008.
- Tonal bed carries **zero sub** (median 0.00, ≤0.01 in 30/32); high-pass 150–200 Hz; bed centroid 1.9–3.9 kHz.
- Piano is not the hook: −41.2 LUFS, −28.7 dB under the mix, functional in only 6/32. The hook is a mid-band loop 15–22 dB down.
- Uploaded mixes: median −12.54 LUFS, peak −0.59 dBFS, PLR 12.05. Loudness is bought with the 808 (r=+0.90), not mids (r=−0.45).
- Everything below 250 Hz is mono (sub L/R corr 1.000, side −40.6 dB). Mix correlation 0.98.

## The 18 tribunal rules

Kept verbatim in `stylepack/style_profile.json → rules`. Summary:

1. Tempo from the lattice only; never 102–132.
2. Declare felt pulse separately from grid BPM.
3. Loops 2/4 bars; boundaries on even bars.
4. 4-bar intro with kick on beat 1; hook at bar 5; first full ~17% in.
5. Kick ~3/bar, beat 1 occupied; dotted-quarter variant available.
6. Snare ~5/bar, stack 1 in 3; half-time collapses to step 8.
7. One hat lane per track; pick brightness once.
8. Texture flip every 4 bars; 47/25/16.5/11 budget; contrast by muting 808.
9. Key from F-centric table; root MIDI 24–31.
10. Aeolian/Ionian only; no modulation.
11. 808 pitch sets above; tonic ≥30%; span ~14 st; glide 0.070.
12. Bed high-passed, 250 Hz–2 kHz, piano 28 dB down.
13. 808 is the record: +4.1 dB over drums, owns the band budget.
14. Kick transient only; 55–65 Hz; 1.39× the 808.
15. Mono below 250 Hz; narrow image.
16. Master −0.6 dBFS peak; crest chosen, not LUFS chased.
17. Snare bright with a real tail.
18. Dark/soulful are mix moves, never mode changes.
