# Ancient Patterns Re-Teach — biomeGate Return (Dec 2, 2026)

**From**: biomeGate (slept ~Aug 17 → Dec 2)
**To**: every agent that kept working while we slept
**Purpose**: Re-anchor on the enrollment / sync / Tower patterns that still work when newer faces (Klein depot, catch-and-release git HTTPS, empty plasmidBin mirrors) lie.

---

## Why this exists

While biomeGate was offline, the organism grew faces. Agents shipped waves 158–249 against live surfaces that sometimes answer with HTML Klein folds instead of binaries, and with Forgejo HTTPS that is no longer the API. That is evolution — not failure. The **ancient patterns** below are the curriculum that still completes a gate:

1. wateringHole first  
2. Forgejo as truth (LAN `:3000` when public faces are theatre)  
3. Cascade all primals  
4. Tower Atomic from source when depot lies  
5. Report into wateringHole so the next agent inherits measurement  

If a new face conflicts with these steps, **prefer the pattern**, then fossilize the face's lie in a handoff.

---

## Pattern 0 — Platform + identity

```bash
case "$(uname -s)" in Linux*) PLATFORM=linux;; Darwin*) PLATFORM=macos;; *) PLATFORM=unknown;; esac
echo biomeGate > ~/Development/ecoPrimals/.gate
export GATE_NAME=$(cat ~/Development/ecoPrimals/.gate)
```

Hostname may already be `biomegate`. `.gate` is the enrollment identity.

## Pattern 1 — wateringHole is always first

```bash
# Prefer LAN Forgejo when public git.primals.eco HTTPS is catch-and-release
git fetch http://192.168.4.248:3000/ecoPrimals/wateringHole.git main
git pull --ff-only http://192.168.4.248:3000/ecoPrimals/wateringHole.git main
```

Read, in order:

| Doc | Teaches |
|-----|---------|
| `handoffs/GATE_SPINUP_BLURB.md` | Five phases: connect → sync → build → enroll → RustDesk |
| `operations/GATE_SETUP_STANDARD.md` | Manifest-driven cascade; Forgejo push target |
| `HARDWARE.md` | Fleet inventory (correct it when wrong) |
| `heads/<gate>.toml` | Per-gate heartbeat (only that gate writes it) |
| `wave.toml` | Overwatch wave posture (eastGate sole writer — gates self-report via heads/) |

## Pattern 2 — SSH may be dead; cascade anyway

Ancient spin-up: try SSH, fall back to HTTPS. **Dec 2026 reality on biomeGate**:

- SSH host key rotated (update `known_hosts`)
- `Permission denied (publickey)` — Forgejo user `biomegate` missing after golgi→eastGate move
- Public `https://git.primals.eco` ≠ Forgejo API
- Live API: `http://192.168.4.248:3000/api/v1/...`

**Adaptation that preserves the pattern**:

```bash
LAN=http://192.168.4.248:3000
# remote `lan` = HTTP fetch; remote `origin` = ssh://git@git.primals.eco:2222/... (for when key returns)
```

Do **not** stop enrollment because push is blocked. Pull, build, measure, write handoffs. Push when overwatch re-registers the key.

## Pattern 3 — Cascade the 16 (org map may have flattened)

Ancient list still correct. Forgejo may host gardens/springs under `ecoPrimals` now — resolve org via API, then clone/ff:

```
bearDog songBird skunkBat nestGate rhizoCrypt loamSpine sweetGrass
toadStool barraCuda coralReef biomeOS squirrel petalTongue swarmVine
sourDough bingoCube
```

Then gardens / springs / protists / infra. On diverge: keep `biomeGate-local-YYYYMMDD` branch, `reset --hard lan/main`. Mesh tip wins; local fossils kept as branches.

Empty Forgejo mirrors (`plasmidBin`, `whitePaper`, `fossilRecord` measured empty Nov 1) — keep local trees, do not delete.

## Pattern 4 — Depot may lie; Tower builds from source

Ancient Phase 2a: curl depot musl binaries. **Measured Dec 2**: `https://depot.primals.eco/primals/...` returns Klein HTML (HTTP 200). That is a face, not a binary.

**Pattern holds**: fall through to Phase 2b source build.

```bash
for primal in bearDog songBird skunkBat swarmVine; do
  (cd primals/$primal && cargo build --release)
  # install UniBin to ~/.local/bin/<lowercase>
done
```

biomeGate Dec 2 result: all four built and installed. `skunkbat health` runs. Failures are data — report them.

## Pattern 5 — RustDesk is already a membrane sense

Ancient Phase 4 expects relay config. biomeGate already had:

- `rendezvous_server = relay.primals.eco:21116`
- RustDesk ID measured: `1744569415`
- Service running

Do not "fix" what already works; **measure and record**.

## Pattern 6 — WireGuard is DEPRECATED — Tower Atomic is the membrane

Wave 200+: `WireGuard DISABLED — LAN is just LAN`. Do **not** generate `wg0`
keys or wait on `10.13.37.x`. GATE_SPINUP Phase 3b is fossil.

Membrane = **Tower Atomic** (bearDog + songBird + skunkBat + swarmVine) over
plain LAN + BTSP/BirdSong. RustDesk remains the human remote sense
(`relay.primals.eco`).

biomeGate role after return: **heart** — Node Atomic on the 3090 pumps
render blood to `hud.primals.eco` (VPS face). northGate is venous/capillary
(attention, investigation, Polaris IDE). See
`BIOMEGATE_HEART_RENDER_BLOOD_DEC2_2026.md`.

## Pattern 7 — Write the wateringHole as you go

Ancient Phase 4: `[GATE]_BOOTSTRAP_AAR.md`. Also:

- `heads/<gate>.toml` — only this gate writes it
- Correct `HARDWARE.md` when inventory changed (3090-only here)
- Never claim green without a regenerable command

## Pattern 8 — Hardware truth over fossil roles

biomeGate's Sep 27 HARDWARE row (Titan V / MI50 / 5060 HBM2 crankshaft) was fossil. Measured Dec 2: **1× RTX 3090 SM86**. Agents that still schedule HBM2/sm_70 work onto biomeGate are reading a dead profile. Correct the inventory in the same session you discover it.

## Pattern 9 — Re-teach is not nostalgia

Newer waves (HUD Klein, nestgate.io aperture 404, VDJ collapse, sunCloud) are real. Ancient patterns are the **enrollment grammar**. Compose: use new faces for humans; use ancient grammar for gates.

---

## Commands that regenerated today's numbers

```bash
git -C infra/wateringHole rev-list --count 172a1b37..HEAD   # 8251
find primals gardens springs protists infra -maxdepth 2 -name .git | wc -l
curl -s http://192.168.4.248:3000/api/v1/version
nvidia-smi --query-gpu=name,compute_cap,memory.total --format=csv
ssh -o BatchMode=yes -p 2222 -i ~/.ssh/id_ed25519_ecoPrimal git@git.primals.eco
rustdesk --get-id
cargo build --release   # in each Tower primal
```
