-- ============================================================
-- WRITE THE KNOWLEDGE INTO BILLO (the one database, hnzekejoaamsnmtqtwie)
-- Run in Supabase SQL Editor. Idempotent. Namespaced billo_kb_*.
-- ============================================================

create table if not exists public.billo_kb (
  id bigint generated always as identity primary key,
  tag text, title text, facts text, billo_verdict text, sources text[],
  created_at timestamptz default now()
);

truncate table public.billo_kb;

insert into public.billo_kb (tag,title,facts,billo_verdict,sources) values
('reverse-engineer','Stremio','Shell is empty; all content via addons (Cinemeta=metadata, Torrentio=streams, OpenSubtitles) over HTTP: manifest.json -> /catalog -> /meta -> /stream. Playback via stremio-shell (Qt+libmpv) or stremio-web. History=Trakt, premium=Real-Debrid.','Billo Hub: browser-native, addon-protocol compatible, channels on top, history=Billo OS events.','{github.com/Stremio/stremio-core}'),
('reverse-engineer','VLC (libVLC)','Plays everything via tiny core + ~500 swappable modules (demuxers/codecs/filters/outputs) over ffmpeg/libavcodec.','Billo Player: browser-native, play-anything + channels + capture + clips + Billo OS events.','{videolan.org,wiki.videolan.org}'),
('reverse-engineer','OBS Studio','scene -> source -> encoder -> output pipeline; sources (display/game/window/browser/media), audio mixer, hw encoders, RTMP, virtual cam.','Capture lane inside Billo Player + Billo Live.','{docs.obsproject.com/backend-design}'),
('retro-tv','Retro TV stack','Schedulers (ErsatzTV, Tunarr, DizqueTV) -> FFmpeg playout + bumpers + watermark; aggregators (TV Viewer 8k+ channels, HackerTV feed->channel).','Billo Channels: browser-native, AI auto-DJ, decade simulator, comedy/school lanes.','{github.com/ErsatzTV/legacy,github.com/chrisbenincasa/tunarr,github.com/tv-viewer-app/tv_viewer}'),
('streaming-apps','Movie/TV apps','Cinema HD dead; BeeTV/TeaTV/Nova/MovieHD blocked; scraper scene collapsed. Stremio (9.5) free winner; legal free=Tubi+Pluto; paid=Netflix/Max.','Own your content on Billo instead of a dying APK scene.','{firestick.io,firesticktricks.com}'),
('hisd','HISD vendor playbook','IonWave -> win award -> forms. CH(LOCAL) $100k/$1M lines. Code of Silence. CIQ + Form 1295. HUB 20/25%. Freelance RLA RFP open to Dec 18 2026.','Story City = BSE LLC dba Story City Learning; Brandy takes freelance lane.','{houstonisd.ionwave.net,supplierdiversity.com}'),
('curriculum','Story City 4th ELAR','4 wks, TEKS 110.6, HISD NES. 45-min lessons, 3 tiers (Learn/Secure/Accelerate) + slides + speaker notes + answer keys + DOL. Quiz/study/homework/teacher/generative per week. Gamified.','Licensable, district-ready, original content.','{story-city-learning.netlify.app}'),
('speaking','TEDx Brewster Park ED','NETA-hosted, theme EmpowerED. Rita Pierson=champion anchor; Schleicher/OECD=data lane. Billy = voice/entertainment + standards.','Talk: Every Kid Needs a Champion - and a Game.','{tedxbrewsterpark.com}'),
('operations','Gmail teardown','Cancel: TV Remote $4.99/wk, Final Draft, Google AI Ultra $99.99/mo (downgrade). Fix Prime payment. Broken download: Funniest Wins .downiepart -> re-grab YouTube.','~$1400/yr back, nothing lost.','{gmail.com}');

select 'Billo Intel written' as status, count(*) as entries from public.billo_kb;
