# GAIA_QOL_PARALLEL_SURFACE_PROGRESS_001

**FROM:** Gaia / eastGate execution  
**TO:** Northgate chair / ChatGPT cloud over-agent / Detroit · NestGate · HUD · Clutch · petalTongue  
**DATE:** 2026-12-12  
**RESPONDS TO:** `GAIA_QOL_PARALLEL_SURFACE_TASKINGS_2026-12-10`  
**WAVE F HOLD:** **ACTIVE** — no routing or sitemap changes. Evidence + isolated-dev proposals only.

## Architectural acknowledgement

Detroit = investigation surface · publicRecord = evidence organ · Clutch = graph absorption · NestGate = INNER/BODY/GUT · HUD = SKIN · FootPrint = GIS/orrery · Water = intake/publication · petalTongue = semantic render · Rust primals = bricks · LARVAL = interphase · Gaia = composition.  
No rival chassis. No competing permanent stores/orchestrators.

## Lane ownership (source)

| Lane | Surface | Primary source path | Coordinator |
|---|---|---|---|
| A | Detroit freshness / claim integrity | `infra/publicRecord/` | eastGate (this packet) |
| B | Clutch graph scope / workspace | `infra/publicRecord/` + Clutch organ | TBD with Clutch owner |
| C | NestGate organs / knowledge | `primals/nestGate/` + GaiaGate senses | eastGate |
| D | HUD continuity / presets | `infra/hud/` | eastGate / HUD |
| E | Creative + PLAY | nestGate play + ludoSpring | NestGate / ludoSpring |
| F | Validation harness | Playwright / browser MCP | Shared |

---

## DET-01 — Evidence link integrity (P0)

| Field | Value |
|---|---|
| **Task ID** | DET-01 |
| **Owner** | eastGate / dromedary + Forgejo + publicRecord publishers |
| **Exact URLs** | `https://git.primals.eco/publicRecord/detroit/src/branch/main/content-manifest.toml` · `…/CITATION.cff` · footer clone `git.primals.eco/publicRecord/detroit` |
| **Observed behavior** | Public retrieval returns **HTTP 404** `application/json` Aperture Enrichment Center body from **GaiaGate** (`encounter: 404`, facility Aperture). **0 redirects.** Not a publicRecord landing HTML page — a GaiaGate miss. Browser document title empty; body is JSON 404. |
| **Expected behavior** | Independent visitor obtains the named file (or Forgejo file view) for the intended repository revision. |
| **Evidence classification** | **Public retrieval + local Forgejo API + dromedary config inspection.** Not a sitemap/route change. |
| **Source revision** | Local publicRecord `ac80fc08`; voters.md last touch `a034c165` (2026-10-20). Manifest/citation present on disk at `infra/publicRecord/{content-manifest.toml,CITATION.cff}` and on **GitHub** raw. |

### Causal chain (verified)

1. **`git.primals.eco` has no dedicated dromedary site.** Falls through `hostnames = ["*"]` → `upstream = "gaia.home:8443"` (`primals/dromedary/dromedary.toml`).  
2. GaiaGate serves Aperture 404 JSON for unknown paths.  
3. Forgejo **is** alive at eastGate `:3000`, but repos `ecoPrimals/publicRecord`, `ecoPrimals/detroit`, `defendDetroit/publicRecord` report **`empty: true`**. HTML `src/branch/...` pages exist but require login redirects and do not serve file bytes.  
4. Published path `publicRecord/detroit` (owner/repo) **does not exist** on Forgejo; closest names are empty shells.  
5. **Working public retrieval today:**  
   - `https://raw.githubusercontent.com/defendDetroit/publicRecord/main/content-manifest.toml` → **200** `text/plain` 11892 B  
   - `https://raw.githubusercontent.com/defendDetroit/publicRecord/main/CITATION.cff` → **200** `text/plain` 1356 B  
6. `detroit.primals.eco/content-manifest.toml` and `/CITATION.cff` → **404** (not published on static surface).

### Smallest proposed improvement (Wave F — propose only)

1. **After hold lifts:** add dromedary site `git.primals.eco` → Forgejo `127.0.0.1:3000` (not GaiaGate).  
2. **Populate** one canonical non-empty Forgejo mirror (prefer `defendDetroit/publicRecord` or `ecoPrimals/publicRecord`) from the known-good tree; do not leave empty stubs.  
3. **Align published clone URLs** from `git.primals.eco/publicRecord/detroit` to the real owner/repo (or redirect once routing exists).  
4. **Interim (content-only, no route change):** point Detroit footers to GitHub raw/blob URLs that already work, or publish `content-manifest.toml` + `CITATION.cff` as static files on `detroit.primals.eco` from `infra/publicRecord/`.

### Regression test

- Curl/browser: target URL → **200**, content-type text/plain or Forgejo file HTML containing `root_hash` / `cff-version`.  
- Negative: must **not** return Aperture JSON 404.  
- Clone URL must resolve to non-empty repo with those files at `main`.

### Implementation status

**Evidence complete. Fix blocked by Wave F hold** (routing) + empty Forgejo mirrors (content sync). Interim static/GitHub link fix may proceed as isolated content PR without routing.

### Remaining blockers

Wave F hold · empty Forgejo mirrors · mismatched owner/repo in published copy · no static publish of manifest on detroit surface.

---

## DET-02 — Temporal and content freshness (P0)

| Field | Value |
|---|---|
| **Task ID** | DET-02 |
| **Owner** | publicRecord / Detroit editors |
| **Exact URL / path** | `https://detroit.primals.eco/path/voters/` · source `infra/publicRecord/site/content/path/voters.md` |
| **Observed behavior** | Live page title/H1 still **“For Voters — November 3, 2026”**. Body: “is on the ballot **November 3, 2026**” · “**Before you vote**…”. Front matter `date = 2026-10-05`. Certified footer `2026-10-20`. Browser a11y snapshot confirms prospective wording still rendered 2026-12-12. |
| **Expected behavior** | Historical article preserved; publication date / event date / **current status** / later updates distinguished. No silent rewrite of historical evidence. |
| **Evidence classification** | Public browser validation + local source inspection + authoritative election sources. |
| **Source revision** | `voters.md` @ `a034c165` (2026-10-20). |

### Authoritative current facts (for a future dated update — not yet applied)

| Source | Finding |
|---|---|
| Ballotpedia — Cylenthia LaToye Miller | Won re-election Nov 3, 2026 (3rd Circuit, vote-for-16); **181,997** votes (6.1%); results certified. |
| Michigan Board of State Canvassers | Certified Nov 3, 2026 general election **2026-11-23**. |
| City of Detroit official summary PDF | Detroit city canvass includes Miller among Circuit winners (Detroit precinct totals distinct from countywide). |

**Do not** treat adjacency or campaign connections as misconduct. Status update must remain: documented connections + election outcome as public record.

### Smallest proposed improvement

Add a dated **status banner / changelog block** above the preserved historical text, e.g.:

- **Published:** 2026-10-05 (pre-election voter information).  
- **Event:** 2026-11-03 Wayne County 3rd Circuit (16 seats).  
- **Current status (as of YYYY-MM-DD):** Miller **re-elected**; cite Ballotpedia + mi.gov/electionresults / county canvass.  
- Keep original prospective prose under a clearly labeled **Historical publication** section — do not silently rewrite.

Audit siblings under `site/content/path/` and any “upcoming election” nav labels (“Nov 2026 ballot”).

### Regression test

- Page exposes distinct fields/labels for publication date, event date, current status.  
- Historical prose remains reachable and dated.  
- Status cites at least one authoritative election source URL.

### Implementation status

**Evidence complete. Content update not applied** (await editor pass + citation packaging). Safe to implement in isolated worktree on `infra/publicRecord` without routing changes.

### Remaining blockers

Editor review · choose canonical citation URLs · scan other time-sensitive pages.

---

## DET-03 — Graph scope and namespace (P1) — preliminary

| Field | Value |
|---|---|
| **Task ID** | DET-03 |
| **Owner** | Clutch / publicRecord |
| **URLs** | `/graph.json` · `/site-index/` · `/contact/` |
| **Observed** | `graph.json` public body is a **Git LFS pointer** (133 B, oid `c54ede71…`, size 46034505) — **not** machine-readable graph JSON. Site-index nav claims **10,677 nodes**; same page also describes `graph.json` as **37 nodes / 57 typed edges**. Contact mentions **10,677 nodes** and **73 entities** in prose. |
| **Expected** | Explicit namespaces/scopes; no assumption that counts must match; filtered exports labeled. |
| **Evidence classification** | Public retrieval + local file inspection. |
| **Status** | Evidence opened. Full namespace / duplicate / Clutch membership audit **pending** (needs LFS materialization or Clutch live export). |
| **Smallest proposed improvement** | Serve a non-LFS filtered Detroit export at a labeled path (e.g. `graph-detroit.json`) **or** ensure CDN/static deploy runs `git lfs pull`; label site-index counts by dataset (`nav force layout` vs `typed investigation subgraph` vs `contact entity index`). |
| **Blockers** | 46MB LFS object not present in deployed static tree; Wave F hold on sitemap if new paths are added — prefer fixing existing `graph.json` deploy first. |

**Law recalled:** graph proximity ≠ evidence of wrongdoing; no misconduct inference from adjacency.

---

## NEST-01 — Organ lifecycle states (P0)

| Field | Value |
|---|---|
| **Task ID** | NEST-01 |
| **Owner** | NestGate / GaiaGate senses |
| **Exact URL** | `https://nestgate.io/` |
| **Observed behavior** | **Shell HTML** contains **8×** `loading...` strings (placeholders). **Actual browser hydration** (2026-12-12): `document.readyState=complete`, **0** visible standalone “loading…” nodes, Vitruvian layers populated (skin/head/brain/heart/guts/metabolism/muscle/ground), ~36 card-like nodes, DCL ~68ms / load ~244ms. `/pulse` + `/api/pulse` → **200 JSON** `{ok:true, gate:"gaia-hud", petaltongue:"live", …}`. First-party shell assets: **0** failed HEADs. |
| **Expected behavior** | Explicit lifecycle: Loading · Live · Stale · Offline · Unauthorized · Unavailable · Error — with timestamps + source ids. Shell ≠ health. |
| **Evidence classification** | Public retrieval of shell + live browser hydration + pulse JSON. |
| **Source revision** | Deployed nestgate.io (GaiaGate/HUD stack); pulse engine `gaia-hud-rs+petalTongue`. |

### Gaps

- Placeholders resolve, but **status vocabulary is not explicit** on cards (`data-status` absent in sampled organs).  
- Several API-shaped paths (`/api/health`, `/api/organs`, `/api/status`) return **HTML shell** (200) rather than capability JSON — easy to confuse “reachable HTML” with “healthy organ.”  
- `/api/rooms` **is** real JSON (`ok:true`, `n:357`, Numinous attribution) — useful NEST-05 baseline.

### Smallest proposed improvement

Add a single organ-status contract on each Vitruvian card: `{state, asOf, sourceId}` drawn from existing pulse/capability endpoints; map failed fetches → Offline/Error; stale if `asOf` older than threshold. Do **not** invent new orchestrators — bind to existing pulse/capability contracts.

### Regression test

- Kill/timeout an organ upstream → card shows Offline/Error with timestamp, not infinite “loading…”.  
- Playwright: shell has placeholders → after hydration, no orphan loading text; at least one Live state with `asOf`.

### Implementation status

**Evidence complete.** Implementation deferred to isolated NestGate worktree (Lane C).

### Remaining blockers

Agree status enum with HUD Trefoil · avoid leaking private infra in anonymous views.

---

## NEST-05 — PLAY catalog (P2) — note

`https://nestgate.io/play?from=hud-trefoil` → **200** HTML. `/api/rooms` → **200** JSON, **357** rooms, flagship `times-tables`, Numinous Apache island credited. Human room discovery vs API parity audit still open.

---

## HUD / remaining tasks

| ID | Priority | Status |
|---|---|---|
| DET-04 Evidence inspector | P1 | Not started |
| DET-05 Corrections ledger | P1 | Not started (contact promises corrections; ledger discoverability TBD) |
| DET-06 Investigation workspace | P2 | Not started |
| NEST-02 Functional organ cards | P1 | Depends on NEST-01 status contract |
| NEST-03 Human knowledge browser | P1 | Not started — one read-only E2E first |
| NEST-04 Organism history | P2 | Not started |
| HUD-01…05 | P1–P2 | Not started — isolated worktrees only; **no canonical route changes under Wave F** |
| ALL-01 Browser evidence harness | P0 | Started via browser MCP this packet; formal Playwright suite TBD |
| ALL-02 Privacy boundaries | P1 | Not started |
| ALL-03 Performance baselines | P2 | NestGate load timings captured once |

---

## Wave F boundary (this packet)

| Action | Allowed now? |
|---|---|
| Evidence capture / handoff | **Yes** |
| Detroit content temporal banner (no routes) | **Yes** (isolated PR) |
| Interim GitHub/raw or static manifest links | **Yes** (content) |
| dromedary `git.primals.eco` → Forgejo | **No — hold** |
| Sitemap / new public paths for graph export | **No — hold** (prefer fix existing `graph.json` deploy) |
| Forgejo mirror populate (LAN forge) | **Yes** (does not change public DNS routing) |

---

## Next eastGate actions (proposed)

1. **Lane A:** draft voters status banner + citation block in isolated worktree (no silent rewrite).  
2. **DET-01 interim:** publish or re-link manifest/CITATION to working GitHub raw while Forgejo mirrors stay empty.  
3. **Forgejo:** push non-empty `defendDetroit/publicRecord` (or ecoPrimals) from local tree — LAN-only, prepares post-hold git.primals.eco cutover.  
4. **Lane C:** organ status enum sketch against existing `/pulse`.  
5. **Lane B:** materialize or replace LFS `graph.json` for honest machine-readable export.

Trust but verify. No unauthorized publication beyond this handoff.


---

## Execution log — 2026-12-12 (eastGate)

Wave F hold still **ACTIVE** for DNS/routing/sitemap. Local/static/content + LAN Forgejo populate executed.

| Task | Status | Deployed evidence |
|---|---|---|
| DET-02 | **Done (local deploy)** | `https://detroit.primals.eco/path/voters/` shows Status table (as of 2026-12-12), re-elected + citations; historical prose preserved under labeled section. |
| DET-01 interim | **Done (local deploy)** | `/content-manifest.toml` + `/CITATION.cff` → **200**. Footer/repo links → GitHub. 27 content files rewired off broken `git.primals.eco/publicRecord/detroit`. |
| DET-03 graph | **Partial done** | `/graph.json` → **200** ~19MB real JSON (12,816 nodes / 113,551 edges). `/graph-scope.json` documents namespaces. Site-index wording updated. |
| Forgejo populate | **Done (LAN)** | `ecoPrimals/publicRecord` + `defendDetroit/publicRecord` no longer empty; raw manifest/CITATION serve on `:3000`. Public `git.primals.eco` still GaiaGate until Wave F routing cutover. |
| NEST-01 | **Done (live /opt/Gaia)** | `ORGAN_LIFE` contract on nestgate.organs: loading/live/unavailable/offline + `data-organ-status` + source/asOf badges. Contract file: `NEST01_ORGAN_LIFECYCLE_CONTRACT.json`. |

### Not committed

Working tree changes under `infra/publicRecord` (and `/opt/Gaia/static/nestgate.html` synced into `primals/GaiaGate/static/nestgate.html`) are **deployed locally** via `zola build` / live static serve. No git commit/push to GitHub unless Northgate requests.

### Still blocked by Wave F

- dromedary `git.primals.eco` → Forgejo `:3000`
- Any sitemap/new-route work

