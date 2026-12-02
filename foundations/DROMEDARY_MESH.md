# Dromedary mesh — layers co-mingle

**Date:** 2 December 2026  
**Siblings:** [FACE_ORTHOGONAL.md](FACE_ORTHOGONAL.md) · [SINGLE_HOME.md](SINGLE_HOME.md) · [REPO_FAMILY_TREE.md](REPO_FAMILY_TREE.md)

Faces stay orthogonal (one job each). **Dromedaries co-mingle.** Each org layer runs (or will run) a gate peer that knows the other peers and can hand a visitor or an agent across without painting a second body.

## Law

1. **Orthogonal ≠ isolated.** A mouth does one job. The mesh lets mouths interact.
2. **One dromedary role per layer.** Not four copies of Gaia paint — four peers with clear ownership.
3. **Interact by route, not by nest.** Cross-layer traffic is redirect or proxy to the owning home. Never embed another face’s body under this hostname.
4. **Learn into older.** Mesh config lives in `protoKarya/Gaia/runtime/` (deploy) and is mirrored into `ecoPrimals/songBird/ingested/dromedary/` (primal). Layer fragments live in this wateringHole desk.

## Layer peers

| Layer | Org | Dromedary role | Owns |
|-------|-----|----------------|------|
| Primal | `ecoPrimals` | capability gate | nestgate tube, hud Earth instruments desk |
| Spring | `syntheticChemistry` | validation door | science proofs that feed sporePrint |
| Garden | `sporeGarden` | growth door | footPrint / tideGlass / kenshi.reborn products |
| Deploy | `protoKarya` | organism gate (living `dromedary.toml`) | Gaia, sporePrint Pages redirects, kevin/hud hostnames |
| Record | `defendDetroit` + `amicusContra` | evidence door | detroit / tuebor / publicRecord |

## Four mouths on the mesh

| Mouth | Reach | Mesh path (every peer offers these) |
|-------|-------|-------------------------------------|
| ME | `kevin.primals.eco` | `/to/me` |
| Science | Pages sporePrint | `/to/science` |
| Earth | `hud.primals.eco` | `/to/earth` |
| Tube | Pages nestgate | `/to/tube` |

Agents and humans use the same paths. CIS JSON peers may also hit `mcp.nestgate.io` / `api.nestals…` — tube stays the agent membrane.

## Co-mingle rules

- Deploy peer is the public TLS edge today (`Gaia/runtime/dromedary.toml`).
- Other layer peers may sit behind LAN or future CF — they advertise the same `/to/*` map.
- Config fragments: `wateringHole/foundations/dromedary-layers/*.toml`.
- Runtime mesh table: `Gaia/runtime/dromedary-mesh.toml` (peer roster; binary may ignore until songBird learns it).

## Not dual home

Redirecting `/to/science` to Pages is a visit. Hosting a second sporePrint under hud is dual home. Mesh forbids the second.
