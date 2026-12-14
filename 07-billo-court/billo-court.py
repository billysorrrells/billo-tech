#!/usr/bin/env python3
"""
billo-court — custom CLI for the Harris County court system, wired into BILLO.

Mine filings from the Drive index (BILLO), list cases & products, and sync to BILLO.

Usage:
  billo-court mine   [--limit N] [--sync]        # mine court files from Drive index
  billo-court cases  [--number X] [--status S]   # list court cases in BILLO
  billo-court filings [--case X]                 # list filings in BILLO
  billo-court products                           # list sellable products
  billo-court search "<party name>"              # Harris County docket search (via hc-docket MCP)
  billo-court register --number X --style "..." --type T  # create a case row in BILLO
  billo-court wire                               # health-check the BILLO wiring
"""
import os, sys, json, argparse, urllib.request, urllib.parse

SUPABASE_URL = "https://hnzekejoaamsnmtqtwie.supabase.co"

def anon_key():
    p = os.path.expanduser("~/.billo/comm/credentials.env")
    if os.path.exists(p):
        for line in open(p):
            line = line.strip()
            if line.startswith("export SUPABASE_ANON_KEY="):
                return line.split("=", 1)[1].strip()
    return os.environ.get("SUPABASE_ANON_KEY", "")

def rest(table, params=None, method="GET", payload=None):
    key = anon_key()
    url = f"{SUPABASE_URL}/rest/v1/{table}"
    if params:
        url += "?" + urllib.parse.urlencode(params, doseq=True)
    req = urllib.request.Request(url, method=method)
    req.add_header("apikey", key)
    req.add_header("Authorization", "Bearer " + key)
    data = None
    if payload is not None:
        req.add_header("Content-Type", "application/json")
        req.add_header("Prefer", "return=representation")
        data = json.dumps(payload).encode()
    with urllib.request.urlopen(req, data=data) as r:
        return json.loads(r.read().decode())

def print_rows(rows, cols):
    if not rows:
        print("(none)"); return
    for r in rows:
        print("  · " + " | ".join(str(r.get(c, "")) for c in cols))

def cmd_mine(a):
    filt = ["name.ilike.*court*", "name.ilike.*custody*", "name.ilike.*filing*",
            "name.ilike.*motion*", "name.ilike.*petition*", "name.ilike.*decree*",
            "name.ilike.*sapcr*", "name.ilike.*divorce*", "name.ilike.*hearing*",
            "name.ilike.*exhibit*", "name.ilike.*orders*", "name.ilike.*judgment*"]
    params = {"select": "name,path,category,mtime", "order": "mtime.desc",
              "limit": str(a.limit), "or": "(" + ",".join(filt) + ")"}
    rows = rest("drive_files", params)
    print(f"Mined {len(rows)} court-related files from Drive index:")
    print_rows(rows, ["name", "path", "mtime"])
    if a.sync and rows:
        payload = [{"case_number": None, "title": r.get("name"), "file_name": r.get("name"),
                    "drive_path": r.get("path"), "category": r.get("category"),
                    "source": "drive", "bytes": r.get("bytes")} for r in rows]
        rest("court_filings", method="POST", payload=payload)
        print(f"→ synced {len(payload)} rows into court_filings.")

def cmd_cases(a):
    params = {"select": "*", "order": "updated_at.desc"}
    if a.number: params["case_number"] = "eq." + a.number
    if a.status: params["status"] = "eq." + a.status
    rows = rest("court_cases", params)
    print(f"Cases ({len(rows)}):")
    print_rows(rows, ["case_number", "style", "case_type", "status"])

def cmd_filings(a):
    params = {"select": "*", "order": "updated_at.desc", "limit": "100"}
    if a.case: params["case_number"] = "eq." + a.case
    rows = rest("court_filings", params)
    print(f"Filings ({len(rows)}):")
    print_rows(rows, ["title", "source", "drive_path"])

def cmd_products(_):
    rows = rest("court_products", {"select": "*", "order": "price_usd.asc"})
    print("Products for sale:")
    for r in rows:
        price = r.get("price_usd")
        ps = "FREE" if price == 0 else (f"${price:.2f}" if price < 1 else f"${price:,.0f}")
        cad = r.get("cadence") or "one-time"
        print(f"  · {r.get('name'):32s} {ps:>10s} /{cad:8s} [{r.get('tier')}]  {r.get('description')}")

def cmd_search(a):
    name = a.party
    print(f"Harris County docket search for '{name}' → delegates to the hc-docket MCP")
    print("  Run via the agent: mcp__hc-docket__hc_party_search  name=\"" + name + "\"")
    print("  (requires Playwright chromium installed — the installer is running in background)")

def cmd_register(a):
    payload = {"case_number": a.number, "style": a.style, "case_type": a.type,
               "court": "Harris County District Clerk", "status": "open"}
    row = rest("court_cases", method="POST", payload=payload)
    print("Registered case:", row[0].get("case_number"), "→", row[0].get("style"))

def cmd_wire(_):
    try:
        k = anon_key()
        print("BILLO wiring OK — anon key", ("present" if k else "MISSING"))
        print("Tables:", ", ".join(rest("", None) and [] or []) or "(REST base reachable)")
    except Exception as e:
        print("Wire failed:", e)

def main():
    ap = argparse.ArgumentParser(prog="billo-court", description="Billo Court CLI — wired into BILLO")
    sub = ap.add_subparsers(dest="cmd")
    m = sub.add_parser("mine"); m.add_argument("--limit", type=int, default=100); m.add_argument("--sync", action="store_true")
    c = sub.add_parser("cases"); c.add_argument("--number"); c.add_argument("--status")
    f = sub.add_parser("filings"); f.add_argument("--case")
    sub.add_parser("products")
    s = sub.add_parser("search"); s.add_argument("party")
    r = sub.add_parser("register"); r.add_argument("--number", required=True); r.add_argument("--style", required=True); r.add_argument("--type", default="family")
    sub.add_parser("wire")
    a = ap.parse_args()
    if a.cmd == "mine": cmd_mine(a)
    elif a.cmd == "cases": cmd_cases(a)
    elif a.cmd == "filings": cmd_filings(a)
    elif a.cmd == "products": cmd_products(a)
    elif a.cmd == "search": cmd_search(a)
    elif a.cmd == "register": cmd_register(a)
    elif a.cmd == "wire": cmd_wire(a)
    else: ap.print_help()

if __name__ == "__main__":
    main()
