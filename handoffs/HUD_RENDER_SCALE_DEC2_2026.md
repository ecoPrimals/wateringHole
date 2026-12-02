# HUD Render Scale — arterial uptake (Dec 2, 2026)

**From:** biomeGate heart (Ampere / RTX 3090)  
**Parent:** [BIOMEGATE_HEART_RENDER_BLOOD_DEC2_2026.md](BIOMEGATE_HEART_RENDER_BLOOD_DEC2_2026.md) · [JS_TO_RUSTSCRIPT_GLOBE.md](JS_TO_RUSTSCRIPT_GLOBE.md)

## What scaled this beat

| Layer | Action |
|-------|--------|
| Git absorb | Merged `github/main` into local hud (redox cuts 1–5). Restored **274** JS petals dropped by conflict resolve — including `gaia-golgi-membrane-render.js` + `gaia-mendeleev-vitruvian-render.js`. |
| Arterial client | New `js/heart-artery.js` — discovers petalTongue `:8090` (origin → loopback → `192.168.4.113`), paints `#sn-heart` / `#sn-gpu`, proves `math.stat.summary` GPU, emits `gaia:heart-beat`. Wired into `senses.html` Dual Totality. |
| Enzymatic load | `gaia-globe-core.js` boot now pulls Golgi + Mendeleev petals + heart-artery (FISSION cuts were extracted but not re-attached after redox). |
| Heart beat mirror | `site/public/data/biomeGate-heart-beat.json` restored under HUD docroot. |

## Measured (biomeGate)

| Check | Result |
|-------|--------|
| petalTongue heart | active `:8090` · v1.7.0 |
| barraCuda math | active · RTX 3090 Vulkan |
| `/api/compute/status` | `compute_available: true` |
| `POST /api/compute/stat` summary | `gpu_accelerated: true` |
| tessellate/project HTTP | route live; barraCuda `compute.dispatch` still only `zeros/ones/read` — bridge needs op envelope before sphere/perspective blood thickens |

## Push gate

| Remote | Status |
|--------|--------|
| GitHub `ecoPrimals/hud` `main` | ✅ pushed `825dded6d` (merge + heart-artery + petal restore) |
| GitHub `ecoPrimals/wateringHole` `main` | ❌ non-ff — **0 shared base** with Klein LAN history |
| GitHub WH branch | ✅ `biomeGate/heart-render-scale` (PR: `/pull/new/biomeGate/heart-render-scale`) |
| Forgejo LAN `:3000` | HTTP 200 API; git push still needs user/pass or SSH for `biomegate` |
| Forgejo `git.primals.eco` | SSH denied |

## Next arterial beats

1. Open/merge WH PR from `biomeGate/heart-render-scale`, or rebase absorb onto GitHub WH main via path checkout.  
2. Fix petalTongue `physics_bridge` so `compute.dispatch` carries `{op, …params}` for tessellate/project.  
3. Cut #6: CUD bioreactor exon → `globe-bioreactor.js` once `G.metalBands` is assigned before drawModules.  
4. eastGate/VPS Caddy upstream → `192.168.4.113:8090`.  
5. Continue JS → rustScript queue (`gaia-systems`, `hud-interact`, …).
