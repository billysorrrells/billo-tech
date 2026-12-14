-- ============================================================
-- WIRE STORY CITY LEARNING INTO BILLO OS (Billo Binder)
-- Supabase project: hnzekejoaamsnmtqtwie
-- Run in Supabase SQL Editor (Dashboard -> SQL Editor -> paste -> Run). Idempotent.
-- ============================================================

-- 1) Curriculum table (this schema is ours; safe to create)
create table if not exists public.rla_story_city_4th (
  id bigint generated always as identity primary key,
  week text, zone text, day text, lesson text, teks text,
  do_now text, teach text, learn_l1 text, secure text, accelerate text,
  dol text, answer_key text, file_ref text,
  created_at timestamptz default now()
);
truncate table public.rla_story_city_4th;

insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','1','Character Traits & Evidence','(5)(A) (3)','Circle who/where','Trait = inside; action = clue','Word bank + match action→trait + frame','Two evidence sentences, partner check','Predict future trait + ''If Mira were…'' paragraph','Name a trait + cite evidence','caring/responsible/determined — ''never let it go dark''','01-curriculum/week-1-fiction.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','2','Plot: The Story Arc','(5)(A) (3)','Order first/next/last','5-part arc on a hill','Arrange 5 pre-cut plot strips','Write 5 parts in own words','Write 5 parts for a NEW story + label climax','Which part is the climax + why','the lost family finds Mira''s light — the turn','01-curriculum/week-1-fiction.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','3','Theme / Central Message','(5)(A) (3)','Topic vs lesson','Theme = lesson not topic','Circle best theme + copy the quote','Write theme + quote + self-connection','Theme + evidence + counter-scenario','State the theme + evidence','small/steady actions matter — ''it''s not the size of the light''','01-curriculum/week-1-fiction.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','4','Author''s Purpose + Inference','(6)(A) (3)','PIE: which for a story','Inference = clue + what you know','Underline clue + circle schema in 2 ready inferences','Make own inference about Zee + clue','Infer author''s message + 2 evidence + judgment','Make an inference + cite a clue','she cares / responsible — ''one small light guided them home''','01-curriculum/week-1-fiction.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','5','Write a Story Scene','(7)(A)','List 3 ingredients','Model scene + checklist','Complete a framed scene (given char+problem)','Write own 3–5 sentence scene + self-check','Write 5–8 sentence scene + dialogue + labeled climax','Read scene + check char/problem/change','3/3 ingredients + complete sentences','01-curriculum/week-1-fiction.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('1','Story City','Quiz','Week 1 Quiz','all W1','10 items DOK 1–3','Review via study guide','Study guide 1-pager','Scaffolded (word bank)','On-grade','DOK 3 open-ended','N/A','Keys inline in week file');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','1','Rhyme & Rhythm','(5)(C)','Which pair rhymes','Poetry = music of words','Write matching rhyme pair + clap beat','Find 2 pairs + mark beat','Write 2 NEW rhyming lines keeping beat','Write 1 rhyming pair','song/long · lions/lines · shoes/move · small/all','01-curriculum/week-2-poetry-figurative.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','2','Simile & Metaphor','(6)(D)','''like'' or not','Simile=like/as; metaphor=is','Finish ''like'' + ''is'' stems + label','Write 1 simile + 1 metaphor + explain shared idea','Extended metaphor (2–3 lines)','Write 1 simile + 1 metaphor','simile uses like/as; metaphor uses is/are','01-curriculum/week-2-poetry-figurative.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','3','Personification & Imagery','(6)(D)','Can a streetlight blink','Personification = human action to a thing','Circle human action + match picture card','Find 2 examples + describe pictures','Personify a machine + explain feeling','Find personification + the picture','''the city hums'' / ''crosswalk sings'' + sensory picture','01-curriculum/week-2-poetry-figurative.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','4','Repetition & Theme','(5)(C) (3)','Why repeat a word','Repetition = the poet''s highlighter','Circle best theme + copy repeated word','State theme + repeated word + why it matters','Rewrite last line to shift theme + explain','State theme + name a sound device','city is alive/connected (a heart) + repetition/rhyme','01-curriculum/week-2-poetry-figurative.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','5','Write a Poem','(7)(A)','Name 2 devices','Model 4-line draft + checklist','Finish a rhyming fill-in poem','Write 4–6 line poem + label 2 devices','Write 6–8 line poem + 4 devices + poet''s note','Trade + check 2 devices','≥2 devices labeled + complete lines','01-curriculum/week-2-poetry-figurative.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('2','Word Beats','Quiz','Week 2 Quiz','all W2','10 items DOK 1–3','Review via study guide','Study guide 1-pager','Scaffolded (stems)','On-grade','DOK 3 open-ended','N/A','Keys inline in week file');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','1','Central Idea & Evidence','(5)(D)','What is it mostly about','Central idea = umbrella; details = raindrops','Find + copy 1 detail supporting given idea','Write central idea + 2 details','Central idea + 2 details + a research question','State central idea + 1 detail','hive works via roles + communication; ''queen lays every egg''','01-curriculum/week-3-informational.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','2','Text Features','(6)(C)','What are section titles called','Headings/bold/fact box = signposts','Match feature card → job','Identify each feature + write its job','Add new heading + bold + fact-box entry','Explain 1 feature''s job + location','heading=section topic; bold=key term; fact box=quick facts','01-curriculum/week-3-informational.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','3','Text Structure','(5)(D)','''First/then/finally'' = ?','Sequence / cause-effect / compare','Circle structure label from underlined signal words','Identify structure + cite signal word','Write cause/effect paragraph + underline signals','Identify structure + cite signal word','waggle dance = sequence or cause/effect','01-curriculum/week-3-informational.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','4','Main Idea vs Detail + Summary','(5)(D) (3)','Which is the main idea','Summary = main idea + key details','Fill summary blank + cross out 2 fluff details','Write 1-sentence summary + 2 dropped details','Summary + ''so what'' + a headline','Write 1-sentence summary','hive works via roles + communication (main idea + key detail)','01-curriculum/week-3-informational.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','5','Write an Informational Paragraph','(7)(B) (8)','What does a paragraph need first','Model paragraph + frame','Finish a fill-in frame (given topic+details)','Write topic+2 details+close','Write 2 paragraphs + a text feature','Write topic sentence + 2 details','topic + 2 details + closing present','01-curriculum/week-3-informational.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('3','The Intel Map','Quiz','Week 3 Quiz','all W3','10 items DOK 1–3','Review via study guide','Study guide 1-pager','Scaffolded (word bank)','On-grade','DOK 3 open-ended','N/A','Keys inline in week file');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','1','Claim & Audience','(5)(E)','Which is arguable','Claim = arguable side; audience = who','Circle the claim + copy 1 audience clue','State claim + audience + cite clue','Write own claim + identify audience','Identify claim + audience','recess longer; audience = board/principal (''our school'')','01-curriculum/week-4-argument-research.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','2','Reasons & Evidence','(5)(E)','Reason=why evidence=?','Reason/evidence bridge','Match 2 reasons → evidence cards','List both reasons + evidence','Add 3rd reason + rank strongest','Write 1 reason + its evidence','breaks help focus → ''studies show''; calmer → ''teachers say''','01-curriculum/week-4-argument-research.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','3','Counterargument','(5)(E) (4)(J)','What word flips sides','Counterargument = name + answer','Glue ''Some say/But'' halves + circle but','Restate counter + response in own words','Invent new counter + best ''but''','Identify counter + response','''not enough time'' → ''makes learning time better''','01-curriculum/week-4-argument-research.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','4','Research: Find & Cite a Source','(8)','Why cite','Citation = honest + strong','Copy ''According to…'' frame','Write citation for 1 fact','Write ''fact file'' + next question','Write 1 fact + cite source','fact + title/author via ''According to…''','01-curriculum/week-4-argument-research.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','5','Write an Argumentative Paragraph','(7)(C)','Name the 4 ingredients','Model argument + frame','Finish fill-in argument frame','Write 5-sentence argument (all 4)','Write longer argument + call to action','Write claim + 2 reasons + evidence','arguable claim + 2 reasons + evidence + ''but''','01-curriculum/week-4-argument-research.md');
insert into public.rla_story_city_4th (week,zone,day,lesson,teks,do_now,teach,learn_l1,secure,accelerate,dol,answer_key,file_ref)
values ('4','The Boss Battle','Quiz','Week 4 Quiz','all W4','10 items DOK 1–3','Review via study guide','Study guide 1-pager','Scaffolded (frames)','On-grade','DOK 3 open-ended','N/A','Keys inline in week file');

-- 2) Register the live site in the deck (site registry)
insert into public.build_sites (id, name, url, backend, role, status)
values ('story-city-learning','Story City Learning - 4th Grade ELAR','https://story-city-learning.netlify.app','netlify','curriculum','live')
on conflict (id) do update set url = excluded.url, status = excluded.status;

-- 3) Register the project (adjust columns to live schema if they differ)
-- insert into public.deck_projects (kind, owner, title, url, status)
-- values ('site','billysorrells@gmail.com','Story City Learning - 4th Grade ELAR','https://story-city-learning.netlify.app','live');

select 'Story City wired into Billo OS' as status, count(*) as curriculum_rows from public.rla_story_city_4th;