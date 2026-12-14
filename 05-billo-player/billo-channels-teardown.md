# Billo Channels — Retro-TV Engine (teardown → Billo build)

**Mission:** reverse-engineer the "retro TV" stack everyone uses, and build the Billo-own version — a virtual-channel engine that turns Billy's library into always-on, always-live channels, wired into Billo OS. 1000× better = browser-native + one database + AI-programmed + comedy/school lanes.

---

## 1. The stack I tore down (all open source, mapped from their public repos)

| Tool | Stars | What it is | The secret |
|---|---|---|---|
| **Pluto TV** | (free service) | Free ad-supported "linear" TV; 39+ classic-TV channels | *UX reference*: the always-on channel grid + EPG people love |
| **ErsatzTV** | 3,038 (legacy) | Turns a media library into live custom channels | FFmpeg playout → HLS; Collections → Playlists → Programs → Schedules |
| **Tunarr** | 2,724 | "Classic TV experience" from Plex/Jellyfin/Emby | DizqueTV fork, modern; IPTV + NFO |
| **DizqueTV** | 1,772 | Plex → live channels via simulated HDHomeRun tuner or M3U | HDHR emulation is the trick that makes it show up as "real TV" |
| **JellyfinTV** | — | "Simulate any decade of TV from Jellyfin" | Era-accurate bumpers/ads/interstitials = the retro *feeling* |
| **Dispatcharr** | 4,501 | IPTV & stream management | M3U/EPG aggregation + channel ops |
| **Threadfin** | 1,768 | M3U proxy for xTeVe | Mapping many sources into one guide |
| **PseudoTV** | 268 | Kodi addon for fake live TV | In-app channel emulation |

**The one pipeline they all share:**

```
media library → collections/playlists → program list → SCHEDULER
     → playout (FFmpeg transcode + watermarks + bumpers + filler)
     → output (HLS stream / M3U / simulated HDHomeRun tuner)
     → client (TV app, Plex/Jellyfin, or any HLS player)
```

**What makes it feel "retro":** scheduling + bumpers + era-accurate filler + a watermarked channel bug + an EPG. That's it — it's not magic, it's a scheduler over a playlist with FFmpeg on the front.

---

## 2. Billo Channels — the beefed-up version

**Replaces:** ErsatzTV · DizqueTV · Tunarr · Pluto's classic-TV feel. **Name:** `billo-channels` (ships inside Billo Player as the "Channels" lane).

### What we do differently (the 1000×)

| Dimension | Them (ErsatzTV/Tunarr/Pluto) | Billo Channels |
|---|---|---|
| Runtime | Standalone server + FFmpeg | **Browser/edge-native** — Billo Player already plays HLS; scheduling + EPG run in Billo OS |
| Database | SQLite (ErsatzTV) or none | **One database (BILLO)** — channels, schedule, playout events, RLS |
| Programming | Manual | **AI auto-DJ** — point it at a Drive folder, it builds a channel, orders clips, writes bumpers/watermark |
| Retro feel | Manual decade packs | **Decade simulator** (JellyfinTV's idea, ours) — era bumpers + interstitials auto-mixed in |
| Lanes | Generic media | **Comedy + school lanes**: Toxic AF channel · Roast Me channel · Funniest Wins channel · Story City / Word Beats kids' channel |
| Agent control | None | **Agents program channels** via Billo OS (agent.driver → schedule), same as the rest of the hive |
| Telemetry | None | **Every playout is an event** → badges, Street-Cred-style stats, district reporting |

### The channels Billy turns on Day 1
- **Billo Retro** — decade mode (80s/90s/00s) over his stand-up + clips + era bumpers.
- **Toxic AF** — the special + clips, looping, watermarked.
- **Roast Me** — every Roast Me episode + All Def clips.
- **Funniest Wins** — his TBS clips (the parody, the promo, Ep #1.7 "Get Animated") + era filler.
- **Word Beats** — the Story City 4th-grade channel (read-alouds + boss-battle quizzes as "ad breaks").

---

## 3. Schema (one database = BILLO, `bch_*` namespaced)

```
bch_channels   id · slug · name · decade(80|90|00|null) · theme · status · owner
bch_items      id · channel_id · media_ref(drive/url) · title · duration_s · kind(program|bumper|filler|ad) · seq
bch_schedule   id · channel_id · item_id · airs_at · pos        -- what's on next
bch_playout    id · channel_id · item_id · started_at · ended_at · ok  -- THE event log (feeds Billo OS)
bch_epg        (view) channel + now/next + upcoming               -- the guide
```

Rules: RLS on every table (owner sees own channels), `bch_playout` rows are the events Billo OS consumes, nightly backup, never pruned — same house rules as everything else.

---

## 4. Snap into the hive (Billo OS / tool hive)

- **Register** in `build_sites` (id `billo-channels`, url `/billotech/channels/`) + a `deck_projects` row.
- **Product card** (Billotech pattern): `Ch` · **Billo Channels** · Live · *Replaces ErsatzTV · DizqueTV · Tunarr · Pluto classic-TV* · "Turn your library into always-on channels." · Open →.
- **Playback** rides Billo Player (already built, `billo-player.html`) — channels are just HLS/m3u8 entries in its channel list.
- **Events**: every `bch_playout` = one Billo OS event → rules → actions (e.g., "channel went silent" → Telegram alert).

## 5. Build roadmap (phase 1 is done)
1. ✅ **Billo Player** (play + capture + channels + clip + viz + snap-to-Binder) — `05-billo-player/billo-player.html`.
2. **Billo Channels engine** — schedule + EPG + playout-event tables in BILLO (the SQL above; one migration).
3. **AI auto-DJ** — agent that reads a Drive folder, orders clips, writes bumpers (reuses `agent.driver`).
4. **Decade simulator** — era bumper/filler packs (public-domain era stings).
5. **Deploy** to `/billotech/channels/` + the channel cards.

*Sources: [ErsatzTV](https://github.com/ErsatzTV/legacy) · [Tunarr](https://github.com/chrisbenincasa/tunarr) · [DizqueTV](https://github.com/vexorian/dizquetv) · [JellyfinTV](https://github.com/DrewThomasson/JellyfinTV) · [Dispatcharr](https://github.com/Dispatcharr/Dispatcharr) · [Pluto TV classic channels](https://cordcuttersnews.com/pluto-tv-now-has-39-free-classic-tv-channels-heres-the-list/).*
