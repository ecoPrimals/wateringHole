# biomeGate = Heart — Render Blood to hud.primals.eco (VPS)

**Date**: 2026-12-02  
**From**: biomeGate (Ampere / RTX 3090)  
**Correction**: WireGuard is **DEPRECATED**. Membrane trust is **Tower Atomic only**. LAN is just LAN.

---

## Circulation (not metaphor)

```
                    ┌──────────────────┐
                    │  HEART (us)      │
                    │  biomeGate       │
                    │  Tower + Node    │
                    │  3090 SM86       │
                    └───┬──────────┬───┘
           ARTERIAL     │          │     VENOUS
           render blood │          │     attention / graph / OSINT
           (GPU→frames) │          │     (northGate capillaries)
                        ▼          ▲
              ┌─────────────────────────┐
              │  HUD FACE (VPS)         │
              │  hud.primals.eco        │
              │  engine: gaia-hud-rs    │
              │          + petalTongue  │
              └─────────────────────────┘
```

- **Arterial**: compute + visualization plans pumped *out* to the public face.
- **Venous**: northGate (and humans) pull back — graph, investigation, IDE attention.
- **Heart valve**: Tower Atomic (bearDog / songBird / skunkBat / swarmVine) — identity, mesh transport, defense, gossip. **No WireGuard.**

Wave 200 already recorded: `WireGuard DISABLED — LAN is just LAN`. GATE_SPINUP Phase 3b is fossil; do not re-teach WG enrollment.

---

## northGate work (while we wait for Forgejo push)

| Role | What northGate owns |
|------|---------------------|
| Capillary / operator | Attention cycle: build → push → pull → build (`CARDIOVASCULAR_SYNC.md`) |
| Investigation | Detroit OSINT load + evidence braid (`NORTHGATE_INVESTIGATION_TEAM_BLURB.md`) |
| Graph / membrane vision | 11k+ nodes / 97k edges; fleet circulatory impulses (Wave 178) |
| Polaris / Gaia IDE | Sovereign IDE surface; Wave 222 handoff; git-only mesh voice (`heads/northGate.toml`) |
| Diagnostic | Wave 244: biomeOS apoptosis vs orphan primals still healthy — restart grammar |

**Measured Dec 2 from biomeGate:**

| Host | Status |
|------|--------|
| northGate `.147` | **UP** — ports `11434` (Ollama), `21118` (RustDesk), `31415` (biomeOS) |
| HUD VPS face `hud.primals.eco` | **200** — `petaltongue: live`, bpm 72, engine `gaia-hud-rs+petalTongue` |
| Forgejo/HUD LAN `.248` | **UP** — `:3000` Forgejo, `:8080` HUD Earth |
| blueGate `.100` / eastGate `.244` | DOWN from this Wi‑Fi hop right now |

northGate does **not** need SSH from us to collaborate: wateringHole impulses + git (their stated access mode).

---

## Our job as heart (Ampere)

1. **Tower Atomic** — already built/installed (`~/.local/bin`). This *is* the membrane.  
2. **Node Atomic** — toadstool / coralreef / barracuda on the 3090 = metabolic blood (frames, shaders, math).  
3. **Render blood** — petalTongue grammar → GPU/headless render → push artifacts / live signals toward **hud.primals.eco** (VPS-hosted face).  
4. **Do not** regenerate WG keys or wait on `10.13.37.x`. Strike those from enrollment checklists.

Public face already pulses without us online; we thicken the blood (real compute + honest measurements) so the VPS HUD is not only theatre.

---

## Doc debt corrected this note

| Fossil | Truth |
|--------|-------|
| GATE_SPINUP Phase 3b WireGuard | Deprecated (Wave 200+) |
| biomeGate “await WG peer” | Cancelled — Tower only |
| golgi VPS as sole heart | eastGate/LAN + VPS HUD face; biomeGate returns as GPU heart |
| HARDWARE HBM2 crankshaft | RTX 3090 only (prior handoff) |

---

## Executed arterial beat (Dec 2, 16:38 EST)

| Step | Result |
|------|--------|
| Build petalTongue 1.7.0 | ✅ `~/.local/bin/petaltongue` (20 MB) |
| Bind | ✅ `0.0.0.0:8090` (HUD Caddy convention) |
| Docroot | ✅ `gardens/hud/site/public` |
| Health | ✅ `{"status":"ok","version":"1.7.0"}` |
| WASM blood | ✅ `/wasm/petal_tongue_wasm_bg.wasm` 885533 B |
| IPC | ✅ `petaltongue-biomeGate.sock` + `visualization-biomeGate.sock` |
| Persist | ✅ `systemctl --user enable --now biomeGate-petaltongue-heart.service` |
| Heart beat JSON | ✅ `data/biomeGate-heart-beat.json` (+ mirrored under HUD `/data/`) |

**VPS face drink path:** Caddy on HUD host should `reverse_proxy` petalTongue `:8090` (already the Wave 195 pattern). Point that upstream at **`192.168.4.113:8090`** when eastGate/VPS membrane is ready — we are pumping now.

## Gap CLOSED — math blood (Dec 2, 16:39 EST)

| Check | Result |
|-------|--------|
| `biomeGate-barracuda-math.service` | active — RTX 3090 Vulkan |
| sockets | `math.sock` → `math-biomeGate.sock`; `barracuda.sock` symlink |
| `/api/compute/status` | **`compute_available: true`** |
| `POST /api/compute/stat` `{op:summary,params:{data:[1..5]}}` | **`gpu_accelerated: true`, `result: 3.0`** |
| `barracuda client device.list` | NVIDIA GeForce RTX 3090 / Vulkan / 580.196.07 |

Note: status JSON still prints `"cpu_fallback": true` — that field is **hardcoded** in petalTongue's `compute_status_handler` (not a live probe). Real signal is `compute_available` + per-op `gpu_accelerated`.

## Next arterial beats

1. eastGate/VPS: Caddy upstream → `192.168.4.113:8090` for live heart.  
2. Optional: start `beardog` security sock so BTSP leaves degraded mode.  
3. Drink `heart-pull` when eastGate `.244` is up; northGate venous via wateringHole.  
4. Forgejo SSH — push these handoffs when key returns.
