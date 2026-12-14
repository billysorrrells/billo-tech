# beatlab skill

Style engine + BILLO API + 8-agent tribunal for the Fundraisers Productions
Memphis 808 catalog (owned by BSE LLC since 2026-12-14).

- `SKILL.md` — entry point, quick start, locked style table, wiring
- `references/style-dna.md` — measured DNA + the 18 tribunal rules
- `references/tribunal.md` — the 8-lane build → audit → revise loop to 10/10

Install locally: `cp -R skills/beatlab ~/.agents/skills/beatlab`

Engine: `/Users/billysorrells/fundraisers/beatlab` · BILLO schema `beatlab`.

## Writing to this repo

`git push` and `gh` writes fail (403, read-only PAT, no SSH key). Use:

```bash
billo-gh commit billysorrrells/billo-tech "msg" skills/beatlab/SKILL.md --dest=skills/beatlab
billo-gh issue  billysorrrells/billo-tech "title" body.md
```
