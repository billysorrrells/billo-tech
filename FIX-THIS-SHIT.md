# FIX THIS SHIT — Brutal Teardown & The Fix List

Two things, done. (1) The app everyone's talking about *now*. (2) The teardown of what's actually in your Gmail — every recurring charge, what's bleeding you, and the exact fix.

---

## PART 1 — The app everyone is talking about NOW (Nov 2026)

**TV Viewer** — *"Community-powered IPTV player with 8,000+ crowdsourced channels. Android, Windows, Linux. Free forever."*
Source: [github.com/tv-viewer-app/tv_viewer](https://github.com/tv-viewer-app/tv_viewer)

**Runner-up viral:** **HackerTV** — 24/7 TV channels that auto-broadcast the most-recommended YouTube videos from Hacker News.
Source: [github.com/dsalzman/hackertv](https://github.com/dsalzman/hackertv)

### Brutal teardown — why these win
- **TV Viewer**: it's not the schedule *engine* (ErsatzTV/Tunarr), it's the **aggregator + player**. The hook = **8,000+ crowdsourced channels** — the community uploads/finds the M3U sources, so the app is instantly full of "free TV" with zero setup. That's why it's spreading: *nothing to configure, just open and surf.*
- **HackerTV**: the "**algorithm → channel**" trick — it turns a ranked feed (HN's top YouTube links) into a *scheduled, always-on channel*. That's the pattern to steal: **auto-program channels from any ranked source.**

### The Billo angle (why this is our kill shot)
Both prove the same demand: **people don't want to build channels — they want to open an app and flip.** Billo Channels becomes 1000× by doing *both*:
1. **Aggregation** (TV Viewer) → crowd/agent-sourced channel lists.
2. **Auto-programming** (HackerTV) → "point at any folder/feed, it becomes a channel."
3. Plus what they don't have: **Billo OS wiring, one database, comedy/school lanes.**

---

## PART 2 — Your Gmail teardown (the shit to fix)

### 🔴 Cancel / kill (bleeding you)
| Charge | $ | The problem | Fix |
|---|---|---|---|
| **TV Remote – Universal Control** | **$4.99/week** (~$260/yr) | Free trial auto-converted May 11. A *remote app*. | Google Play → Subscriptions → **cancel**. Highest priority. |
| **Final Draft** | renewing (Stripe) | You built **Billo Draft** to *replace* Final Draft. Stop paying the thing you replaced. | Cancel in Final Draft → eat your own dogfood. |
| **Google AI Ultra (20TB)** | **$99.99/mo** (~$1,200/yr) | You climbed 5TB $19.99 → 10TB $49.99 → 20TB $99.99 | Downgrade to 5TB ($19.99) unless you truly need 20TB — saves ~$960/yr. |

### 🟡 Decide
| Charge | $ | Note |
|---|---|---|
| **ChatGPT Business (OpenAI)** | renews Nov 9 | Billy's Workspace. Verify you use it; downgrade if not. |
| **Anthropic** | paused Nov 10 | Resume or let it stay paused. |
| **Amazon Prime** | paused (payment method) | Fix the card or cancel — it's just sitting paused. |

### 🟢 Keep (legit)
- **GoDaddy $10.65** (domain) — keep.
- **Netlify** invoices — that's your Billo site hosting, keep.
- **Google Workspace** — already scheduled for cancellation. Good.

### 📥 The broken download (the original "fix this shit")
- `001 - Funniest Wins, Finally.downiepart` = a **half-finished Downie download** (DRM/stalled). Delete it, re-grab "Funniest Wins, Finally" **from YouTube** (your `[j8g3m9EkHVA]` rip proves YouTube works). Your playable clips (parody, promo, TBS clips folder) are already in Drive — nothing's lost.

---

## Total bleed, brutal math
Cancel TV Remote + downgrade Google One + cancel Final Draft ≈ **$1,400+/yr back** without losing anything you use.

*I can't hit "cancel" on your Google Play/Stripe accounts for you — but every line above is a 60-second fix in the right app. Say the word and I'll draft the cancel/refund emails.*
