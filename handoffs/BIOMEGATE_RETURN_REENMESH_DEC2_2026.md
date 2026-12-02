# biomeGate Return + Re-enmesh — Dec 2, 2026

**From**: biomeGate (192.168.4.113)
**To**: eastGate overwatch + membrane
**Date**: 2026-12-02
**Context**: Offline ~Aug 17 → Dec 2 (~3.5 months). Host locked during GPU swap testing; returned with **RTX 3090 only**.

---

## Hardware reality (measured today)

| Item | Value |
|------|-------|
| Host | `biomegate` / Threadripper-class box (125 GiB RAM) |
| GPU | **1× NVIDIA GA102 GeForce RTX 3090** @ `0000:49:00.0` (`0x2204`) |
| Driver | `nvidia` bound; `/dev/nvidia0` present; `nvidia-smi` lists GPU |
| Missing vs HARDWARE.md Sep 27 | No Titan V, no MI50, no K80, no 5060 — swap lockup retired the old test set |
| Uptime at survey | ~7 minutes (fresh boot) |

`HARDWARE.md` and `operations/GATE_SETUP_STANDARD.md` still describe biomeGate as Titan V / MI50 / 5060 HBM2 bench. That profile is **stale**. This handoff is the correction until HARDWARE.md is rewritten.

Ampere SM86 (3090) is a different sovereign path than Kepler/Volta work frozen in Aug (K80 / Titan V).

---

## What we found on return

### Local freeze
- Local tip before pull: wateringHole `172a1b37` (Aug 17 S383 AAR), toadStool `9763b4daa` (VBIOS `0xA8` localisation).
- No `.gate` file existed; restored as `biomeGate`.

### Membrane / Forgejo
- `git.primals.eco` SSH host key **rotated** while we were down (expected after eastGate/Forgejo moves).
- known_hosts updated to current `:2222` RSA `SHA256:lYHfuL6FMcjfstEgyXUVdt3cqyrTXo1QSFMFelAglZw`.
- **SSH auth denied** (`Permission denied (publickey)`). Forgejo user search for `biome` returns empty — key/account likely dropped when golgi→eastGate Forgejo migrated.
- Public Forgejo HTTPS (`https://git.primals.eco/...`) is now the Klein/catch-and-release face, **not** the API.
- Live Forgejo on LAN: `http://192.168.4.248:3000` — `{"version":"10.0.1+gitea-1.22.0"}`.

**Public key to re-register** (eastGate admin):

```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEapXduUxRhY4pWN+hhWtKzZP81ko0Kprhjm73yN90z4 biomegate@primals.eco
```

Fingerprint: `SHA256:gQhpw6nM+xmqGPyF6O1DvjMOuu6X/60LZA5xDEIITeg`

Until then: all pulls use `lan` remote → `http://192.168.4.248:3000/ecoPrimals/<repo>.git`.

### wateringHole
- Fast-forwarded **8,251 commits** (`172a1b37` → `804c4de0d`, Wave 239e / Nov 15 tip on Forgejo).
- `wave.toml` still marks `biomeGate` under `[gates].dead` (Wave 179b snapshot, Nov 4). Needs overwatch resurrection once we enroll.

### Core primals pulled (ff-only via LAN)

| Primal | Was (Aug) | Now |
|--------|-----------|-----|
| toadStool | `9763b4daa` | `cd6820e0a` (2026-11-23) |
| coralReef | `1b56a68` | `932ab55` (2026-11-23) |
| barraCuda | `a4a1d3e7` | `fb2170f3` (2026-11-17) |
| nestGate | `31a31aba` | `bc97e92c` (2026-11-23) |
| biomeOS | `7ca5d582` | `6aa0eb1a` (2026-11-28) |
| petalTongue | `a1a10f30` | `ea7751dc` (2026-11-28) |

---

## Organism surfaces (felt today)

| Surface | Result |
|---------|--------|
| `https://hud.primals.eco` | 200 — Gaia HUD (GIS + senses / Klein-inverted) |
| `http://192.168.4.248:8080` | 200 — HUD · Earth UI (LAN) |
| `https://primals.eco` | 200 — Gaia organism map; claims 17 primals / 10 gates / 21 HTTPS sites |
| `https://primals.eco/pulse` | `{"ok":true,"gate":"gaia-hud","stack":"biomeOS","petaltongue":"live","beats":41010,"bpm":72,"engine":"gaia-hud-rs+petalTongue"}` |
| `https://water.primals.eco` | 200 — wateringHole public face |
| `https://nestgate.io` | 404 aperture JSON at `/` — Klein fold lives as concept + MCP; root not a brochure |
| `https://nestgate.io/tube` | Membrane + MCP face (72 BPM) |
| RustDesk | service running on this host |

### LAN feel (this boot)

| IP | Status | Notes |
|----|--------|-------|
| `.113` | UP | this host (biomeGate) |
| `.248` | UP | Forgejo + HUD stack (`git.primals.eco`) |
| `.2` | UP | MikroTik |
| `.126` `.127` `.131` | UP | peers |
| `.1` `.110` `.111` `.237` `.244` | DOWN from here | may be Wi-Fi vs wired segment / offline |

Dual NIC: `wlo2` 192.168.4.113/22 + `enp67s0` 192.168.47.99/24.

---

## Up-to-speed (what changed while we were dead)

1. **golgiBody → eastGate membrane** — Forgejo, depot, cascade hub moved; golgi marked DEAD in manifest.
2. **Wave count** — local last work was S383 / ~Wave 157k era; wateringHole tip is Wave 249 nightshift (Nov 15) with later primal merges into Nov 28.
3. **Surfaces** — HUD / water / Klein / sporePrint tense system (`is`/`was`/`will_be`) documented in `TOPOLOGY_HUD_HUB_MEMBRANE_WAVE195.md`.
4. **Fleet** — many new gates (swiftGate, frameGate, grapheneGate/Pixel, graftGate moves, VPS beehive layers). biomeGate listed dead/unknown in recent heads.
5. **Compute triad still exists** — toadStool / coralReef / barraCuda advanced; our Aug Kepler VBIOS / `await_holding_lock` work is upstream-merged into the Nov trees we just pulled.
6. **Gate spin-up standard** — `handoffs/GATE_SPINUP_BLURB.md` + `operations/GATE_SETUP_STANDARD.md` are the re-enroll path.

---

## Re-enmesh checklist (biomeGate)

- [x] Feel LAN + HUD + nestgate + pulse
- [x] Pull wateringHole (8,251 commits)
- [x] Restore `.gate` = `biomeGate`
- [x] Pull Node Atomic + nest + biomeOS + petalTongue
- [x] Document hardware downgrade (3090-only)
- [x] Cascade all 16 primals + gardens/springs/protists/infra (46 repos)
- [x] Tower Atomic source build → `~/.local/bin` (depot was Klein face)
- [x] RustDesk relay confirm (`1744569415` @ `relay.primals.eco:21116`)
- [x] Write `heads/biomeGate.toml` heartbeat
- [x] Ancient patterns reteach + bootstrap AAR + `scripts/lan-cascade.sh`
- [x] `wave.toml`: biomeGate dead → enrolling (self-report; overwatch confirm)
- [x] Node Atomic release build (toadStool/coralReef/barraCuda) on 3090
- [x] **WG deprecated** — struck from checklist; membrane = Tower Atomic only
- [x] Heart role documented (`BIOMEGATE_HEART_RENDER_BLOOD_DEC2_2026.md`)
- [ ] **eastGate**: re-add Forgejo SSH key / user for `biomegate@primals.eco`
- [ ] Repoint/push once SSH works; keep `lan` for HTTP fallback
- [ ] petalTongue install + arterial render path → hud.primals.eco (VPS)
- [ ] Ampere SM86: sovereign/VFIO vs vendor nvidia for mesh compute

---

## Ask of overwatch

1. Re-register the ed25519 key above on Forgejo (user `biomegate` or gate bot account).
2. Confirm preferred IP / hostname for biomeGate on the current /22 (we are `.113` on Wi-Fi).
3. Flip `biomeGate` from `dead` → `enrolling`/`online` in `wave.toml` when ready.
4. Ack hardware profile change: **3090-only Ampere node**, not HBM2 crankshaft — reassign coralReef/hotSpring expectations accordingly.
