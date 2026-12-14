# Stremio — Complete Teardown → Billo Hub (1000×)

Stremio is open source (GPL). This is a teardown of its *actual architecture* — read from its repos and protocol, not decompiled — plus the Billo-own build.

---

## 1. The one-line secret
**Stremio is an empty shell.** It hosts zero content. 100% of content, metadata, streams, and subtitles come from **third-party addons** over a tiny HTTP protocol. The "app" is just a **client that aggregates addons**. That's the whole trick — and the thing Billo Hub copies and beats.

## 2. Component map (what's actually in the repo)

| Component | Repo | Role |
|---|---|---|
| **stremio-core** | Stremio/stremio-core | Headless brain: addon registry, catalog aggregation, library, watch progress, stream resolution. C++ (was JS). |
| **stremio-shell** | Stremio/stremio-shell | Desktop + TV app (Qt/QML). Playback via **libmpv** (same engine as VLC's cousin). |
| **stremio-web** | Stremio/stremio-web | Browser client (React). |
| **stremio-server** | Stremio/stremio-server | Casting/streaming server to other devices. |
| **Cinemeta** | (official addon) | Default metadata: posters, cast, ratings (from TMDB/IMDb). |
| **Torrentio** | community addon | Torrent streams (magnet/infoHash), P2P + optional Real-Debrid cache. |
| **OpenSubtitles** | community addon | Subtitle lookups. |
| **Trakt** | integration | Scrobble + sync watch history (third-party). |
| **Real-Debrid** | external service | $3/mo premium cached streams → instant 1080p/4K. |

## 3. The addon protocol (this IS the product)

Every addon is a plain HTTP API:

```
GET {base}/manifest.json            → { id, name, version, types:["movie","series","channel","tv"],
                                        resources:["catalog","meta","stream","subtitles"],
                                        catalogs:[{type,id,name}], idPrefixes:["tt"] }
GET {base}/catalog/{type}/{id}.json → { metas:[ {id,type,name,poster,background,description,
                                        genres[],imdbRating,year,releaseInfo} ] }   (+ ?search=, &skip=)
GET {base}/meta/{type}/{id}.json    → { meta:{...} }
GET {base}/stream/{type}/{id}.json  → { streams:[ {name,title,url | infoHash+fileIdx | externalUrl} ] }
GET {base}/subtitles/{type}/{id}.json
```

**Why this wins:** anyone can write an addon in an afternoon. The catalog, the torrents, the subtitles, the "channels" — all decentralized. The client just merges them.

## 4. Weaknesses → the 1000×

| Stremio gap | Billo Hub fix |
|---|---|
| Desktop/TV = heavy Qt shell + libmpv install | **Browser-native** — one URL, no install, plays via native video + hls.js + WebTorrent |
| No linear TV / channels (that's ErsatzTV's job) | **Billo Channels** layered on top — schedule your library into 24/7 channels |
| Watch history = third-party (Trakt) | **Watch history = Billo OS events** (one database, RLS, your data) |
| No agent control | **Agents program addons + channels** via Billo OS |
| Torrent playback needs the shell | **WebTorrent in the browser** — torrent streams play with zero install |
| Metadata/streams die with each addon | **Addon-protocol compatible** → inherits every existing addon (Cinemeta, Torrentio, OpenSubtitles…) from day one |

## 5. What's already built (working now)
- **Billo Hub** (`06-billo-hub/billo-hub.html`) — Stremio-compatible client in the browser: addon manager, catalog browser, search, torrent + HLS + direct playback, Billo OS events. Seeds **Cinemeta** so browse/search works instantly; add **Torrentio** (or any addon) and it streams.
- **Billo Player** (`05-billo-player/`) — the playback + capture core.
- **Billo Channels** (`05-billo-player/billo-channels-teardown.md`) — the linear-TV layer.

## 6. Roadmap (finish the 1000×)
1. Library + watch-history into BILLO (`bch_*` + `bh_*` tables — one migration).
2. Channels UI (browse your channels like Stremio browses catalogs).
3. Agent addon installer (`agent.driver` → add addon → channel).
4. Deploy to `/billotech/hub/` + the hive card (`Hh · Billo Hub · Live · Replaces Stremio`).

*Sources: [stremio-core](https://github.com/Stremio/stremio-core) · [stremio-web](https://github.com/Stremio/stremio-web) · [stremio-shell](https://github.com/Stremio/stremio-shell) · [Stremio addon protocol docs](https://github.com/Stremio/stremio-addon-sdk).*
