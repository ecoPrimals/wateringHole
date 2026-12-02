# biomeGate Bootstrap AAR — Dec 2, 2026

**Gate**: biomeGate (`biomegate` / `.113`)
**Pattern**: `GATE_SPINUP_BLURB.md` Phases 0–4 (ancient), adapted for LAN Forgejo
**Companion**: `ANCIENT_PATTERNS_RETEACH_DEC2_2026.md`, `BIOMEGATE_RETURN_REENMESH_DEC2_2026.md`

---

## Executive

biomeGate returned after ~3.5 months offline with **RTX 3090 only**. Followed ancient spin-up: wateringHole → cascade → Tower source build → measure RustDesk → report. **Blocked on Forgejo SSH push** until eastGate re-registers the ed25519 key. Tower Atomic **builds and runs** on this host.

---

## Phase results

| Phase | Status | Notes |
|-------|--------|-------|
| 0 Connectivity | ⚠️ partial | LAN Forgejo `:3000` OK; SSH key denied; public git HTTPS is Klein face |
| 1 Sync | ✅ | 46 repos with `.git`; 16/16 primals ff to lan tip |
| 2 Build Tower | ✅ | beardog/songbird/skunkbat/swarmvine release → `~/.local/bin` |
| 2 Depot | ❌ face | depot.primals.eco returns HTML 200 — fell through to source (correct) |
| 3 Enrollment | ⏳ | Forgejo user missing; **WG deprecated** — membrane = Tower Atomic only |
| 4 RustDesk | ✅ | ID `1744569415`, relay `relay.primals.eco:21116`, service up |
| Ampere smoke | ✅ | `cargo check -p toadstool-cylinder`; nvidia-smi 3090 / SM 8.6 |
| Node Atomic build | ✅ | coralreef + toadstool release installed; barraCuda lock conflict fixed then built |

### Tower binaries (release)

| Binary | Size | Check |
|--------|------|-------|
| beardog | 8.7 MB | `--help` UniBin OK |
| songbird | 25.3 MB | `--help` UniBin OK |
| skunkbat | 3.5 MB | `health` runs (lineage_id unset → Unhealthy expected) |
| swarmvine | 2.7 MB | `0.1.0` |
| coralreef | 8.0 MB | release OK |
| toadstool | 13.3 MB | release OK |
| barracuda | 5.5 MB | release OK after Cargo.lock conflict repair |

### Cascade census

```
primals: 16 | gardens: 12 | springs: 9 | protists: 2 | infra: 7 | TOTAL: 46
```

Empty on Forgejo (kept local): `plasmidBin`, `whitePaper`, `fossilRecord`.  
Diverged then aligned to `lan/main` with `biomeGate-local-20261202` branches: `ludoSpring`, `agentReagents`, `benchScale`.

### Hardware (corrected)

- GPU: RTX 3090 GA102 `0x2204` @ `0000:49:00.0`, driver 580.196.07, compute 8.6, 24576 MiB
- Prior HBM2/Kepler crankshaft profile: **retired** (swap lockup)

### Keys for overwatch

```
SSH: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEapXduUxRhY4pWN+hhWtKzZP81ko0Kprhjm73yN90z4 biomegate@primals.eco
RustDesk ID: 1744569415
```

**WireGuard**: deprecated (Wave 200+). A WG pubkey was generated during bootstrap in error; discard. Membrane = Tower Atomic over LAN.

---

## What agents should learn from this bootstrap

1. **Faces lie with HTTP 200.** Depot and public git returned success-shaped HTML. Ancient fallthrough (source build / LAN API) saved the session.
2. **Cascade without push.** Enrollment progress is not gated on write access.
3. **Correct HARDWARE.md in-session.** Role fossils schedule wrong work.
4. **Re-teach docs belong in wateringHole**, not only in chat — so sleeping gates wake into grammar.
5. **WireGuard is fossil.** Do not re-teach `wg0` / `10.13.37.x`. Tower Atomic is the membrane.

---

## Remaining (needs eastGate / overwatch)

1. Register Forgejo SSH key / recreate `biomegate` user  
2. Flip `wave.toml` `biomeGate` dead → enrolling/online (eastGate writer)  
3. Confirm depot real path or rebuild musl bins for Ampere gate  
4. Heart path: petalTongue on biomeGate → render blood → hud.primals.eco (VPS)  
5. Coordinate with northGate (venous / capillary) via wateringHole — no WG

---

## Local wateringHole writes this session

- `handoffs/BIOMEGATE_RETURN_REENMESH_DEC2_2026.md`
- `handoffs/ANCIENT_PATTERNS_RETEACH_DEC2_2026.md`
- `handoffs/BIOMEGATE_BOOTSTRAP_AAR_DEC2_2026.md`
- `heads/biomeGate.toml`
- `HARDWARE.md` biomeGate row
- `scripts/lan-cascade.sh` (LAN Forgejo cascade helper)
