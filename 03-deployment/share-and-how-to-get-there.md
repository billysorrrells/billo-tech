# Share & "How to Get There" Log — One Link for Brandy

**Goal:** Brandy clicks ONE link, signs in once with her own account, and everything pulls through. No email attachments.

---

## The honest tooling answer

| Tool | What it actually does | Is it the share link? |
|---|---|---|
| **Composio** | Connects your accounts (Drive, Gmail, Slack, GitHub…) to AI agents and runs tools | ❌ No — it's the plumbing, not a page Brandy opens |
| **Google Drive folder (shared)** | Hosts the files; "Anyone with the link" = one click-to-open | ✅ **This is the link** |
| **Published URL (GitHub Pages / Cloudflare / Netlify)** | Turns `index.html` into a real web page | ✅ Optional, most "watch"-like |
| **HISD IonWave portal** | How the district actually receives bids (portal, not email) | ✅ This is the *district* "no-email" channel |

So: **Composio connects the accounts; Drive (or a published page) holds the share.** The link Brandy receives is a Drive folder link or a web URL.

---

## Option A — Google Drive shared folder (recommended, 2 minutes)

1. `drive.google.com` → **+ New → Folder** → name: `Brandy Brain Trust — 4th ELAR`
2. Zip the whole `hisd-brandy-4th-elar` folder → upload the zip (or drag the folder in).
3. Right-click the folder → **Share** → under **General access** → **Anyone with the link** → **Viewer** (or **Commenter** so she can leave notes).
4. **Copy link** → text/Teams it to Brandy.
5. Brandy clicks → signs in with her Google account → sees `index.html` + every folder. Her login stays on her end. Done.

> To make her land on the dashboard first, also unzip so `index.html` sits at the top of the folder, and put that link at the top of any message: *"Open this, then click index.html — everything is in there."*

---

## Option B — Composio command path (connects accounts, then same Drive link)

```bash
composio whoami                                   # is the CLI signed in?
composio login                                    # if not
composio link googledrive                         # connect your Drive account

# Then the google-drive skill does the create/upload/share:
python scripts/google-drive.py folders create "Brandy Brain Trust - 4th ELAR"
python scripts/google-drive.py files upload ./hisd-brandy-4th-elar.zip --parent <FOLDER_ID>
python scripts/google-drive.py share <FOLDER_ID> --email brandy@example.com --role reader
```

The result is still a Google Drive link — Composio just automated the clicks. Requires the google-drive OAuth setup (`~/.config/agent-skills/google-drive.yaml` + browser consent).

---

## Option C — Published URL (the real "Billo Tech page")

If you want a permanent web address instead of a Drive folder:
1. Push `hisd-brandy-4th-elar` to a GitHub repo (or use Cloudflare Pages / Netlify drop).
2. Set the publish root to the repo / folder with `index.html`.
3. Send Brandy the URL. She opens `index.html`, and every file link resolves to a page.

---

## Option D — Submit to HISD (the district's "no-email" channel)

When actually submitting to HISD, everything goes through the **IonWave portal** — faxed/emailed proposals are not accepted. That's the district-side "attachment portal," separate from sharing with Brandy. See `00-vendor-entry/01-hisd-vendor-registration-workflow.md`.

---

## "How to get there" — one-line map

```
Drive → New Folder → upload zip → Share → Anyone with the link → Viewer → Copy link → send to Brandy
```

That's the whole thing. `index.html` is the landing page (the "watch") that links to every deliverable.
