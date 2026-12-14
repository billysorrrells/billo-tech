# Canva Template Spec & Multi-Format Deployment

**Goal:** take the four week files and push them to the devices HISD campuses already use — fast, free, and teacher-friendly.

---

## 1. Canva for Education (primary deployment surface)

HISD teachers use **Canva for Education** (free for verified teachers/districts — https://www.canva.com/education). It is the fastest visual surface for this product.

### 1.1 The 3-slide-deck templates every lesson maps to

Build these once as Canva templates, then clone per lesson. Each uses the **NES 3-tier labels** so the deck is unmistakable:

| Template | Slides | Contents |
|---|---|---|
| **A. Whole-Group Teach** | 5–7 | Zone art, objective/TEKS, "I Do" model, "We Do" guided, anchor/frame, "Your turn" |
| **B. Tier Stations** | 3 | One slide per tier: **Learn (L1)** / **Secure** / **Accelerate**, each with its activity + frame |
| **C. DOL + Boss Battle** | 2 | DOL prompt, Friday quiz header |

### 1.2 The speaker-notes rule (this is the QC hinge)

In Canva, the **speaker notes** live under each slide (Notes panel). For every slide, paste the matching note **from the week file** — it is already tier-specific. **Never duplicate a note across slides.** Before exporting, run the 5-point QC pass:

1. unique speaker note per slide ✓
2. conventions clean (periods, capitals) ✓
3. tier label on every station slide ✓
4. TEKS on the teach slide ✓
5. answer key matches the DOL ✓

### 1.3 Canva assets to produce (reusable)

- **Zone posters** (4): Story City · Word Beats · The Intel Map · The Boss Battle (dark bg, gold/teal, kid-friendly)
- **Badges** (3–4 per week): Character Detective · Word Beats MC · Intel Agent · Argument Champion + Rookie/Pro/Legend tier pips
- **Leaderboard skin** + **Street Cred ledger** header
- **Read-aloud cards** for the mentor texts (original, no copyright issue)

---

## 2. Multi-format map (everywhere it can live)

| Format | Tool / surface | What to push | Effort |
|---|---|---|---|
| **Master tracking** | Google Sheet | `master-sheet.csv` (import) — 4 wks × days × tier × TEKS × DOL | Low |
| **Daily slides** | Canva for Education | 3 templates cloned per lesson + speaker notes | Low |
| **Quiz (boss battle)** | Quizizz / Blooket / `interactive-quiz.html` | 10-item quizzes per week | Low |
| **Escape-room review** | Genially / Google Forms | "Unlock Story City" door locks | Medium |
| **LMS** | Canvas LMS (HISD uses Canvas) | Upload week files as Pages/Modules; embed the quiz HTML | Low |
| **Classroom** | Google Classroom | Assign homework + study guides as posts; attach CSV per week | Low |
| **Print / paper** | PDF export from the .md or Canva | Study guides, homework, DOL slips | Low |
| **Generative fill** | Diffit / Canva Magic Write / Quizizz AI | The "Generative Prompts" block in each week file | Low |

---

## 3. "Quickest way in as a vendor" — the deployment version

The product deploys on **tools HISD already pays for / uses**, so there is no new software to sell the district on — which removes the biggest adoption objection:

1. **Google Sheets + Drive** — the master + the one-link share.
2. **Canva for Education** — free to teachers; slides + badges live here.
3. **Canvas LMS** — HISD's own LMS; the product drops in as modules.
4. **Quizizz/Blooket** — already common in HISD classrooms; the quizzes are one import away.
5. **Print** — every week has paper fallback (study guide + homework + DOL).

That means the *vendor* sells **the curriculum IP + the generative prompt pack + the NES 3-tier design**, not a new platform. Low friction = fast contract.

---

## 4. The "watch" (one-page dashboard)

`index.html` at the repo root is the landing page — the single link you send Brandy. It links to every week, every vendor doc, the quiz, and the CSV. Share it as a Drive folder ("Anyone with the link") or publish it to a URL. See `share-and-how-to-get-there.md`.
