# Code inventory

**When:** 2 December 2026
**Where:** `C:\Development\FORGE`, every living checkout
**Why:** The next redox wave should land on the mass, not on a small shelf.

Counted: `.rs`, `.py`, `.css`, `.html`. A line is a newline. Volume is bytes on disk. Skipped: `.git`, `target`, `node_modules`, `__pycache__`, `venv`, `dist`. `ingested/` is the fossil body already inside a parent. The focus numbers below leave that out.

## The whole forge

| Kind | Living files | Living lines | Living volume | Fossil files already inside a parent |
|------|-------------:|-------------:|--------------:|-------------------------------------:|
| `.rs` | 19,946 | 5,482,666 | 183 MB | 312 files, 79,403 lines |
| `.py` | 1,312 | 318,506 | 11.6 MB | 36 files, 7,685 lines |
| `.html` | 1,778 | 445,799 | 50.3 MB | 41 files, 1,608 lines |
| `.css` | 57 | 13,053 | 0.45 MB | 5 files, 1,198 lines |

Rust is the mass. CSS is not a wave.

## Living lines by org

| Org | `.rs` lines | `.py` lines | `.html` lines | `.css` lines |
|-----|------------:|------------:|--------------:|-------------:|
| ecoPrimals | 3,690,788 | 60,392 | 248,919 | 3,852 |
| syntheticChemistry | 1,406,187 | 121,647 | 3,198 | 0 |
| protoKarya | 373,407 | 114,702 | 89,976 | 3,966 |
| amicusContra | 0 | 18,553 | 2,758 | 1,680 |
| sporeGarden | 8,744 | 776 | 391 | 1,620 |
| defendDetroit | 3,540 | 2,436 | 100,557 | 1,935 |

## Where the rust sits

These twelve repos are the rust volume. Lines are living lines.

| Repo | Files | Lines | Volume |
|------|------:|------:|-------:|
| `ecoPrimals/toadStool` | 2,900 | 718,846 | 23.0 MB |
| `ecoPrimals/bearDog` | 2,007 | 541,164 | 17.2 MB |
| `ecoPrimals/songBird` | 1,776 | 480,197 | 15.9 MB |
| `ecoPrimals/nestGate` | 1,668 | 413,728 | 12.9 MB |
| `syntheticChemistry/hotSpring` | 1,361 | 394,371 | 14.0 MB |
| `syntheticChemistry/wetSpring` | 1,136 | 367,391 | 13.2 MB |
| `ecoPrimals/biomeOS` | 1,440 | 323,480 | 10.4 MB |
| `ecoPrimals/barraCuda` | 1,222 | 297,180 | 9.7 MB |
| `ecoPrimals/petalTongue` | 979 | 238,329 | 7.5 MB |
| `ecoPrimals/squirrel` | 636 | 196,571 | 6.3 MB |
| `protoKarya/amoeba` | 339 | 187,682 | 8.5 MB |
| `syntheticChemistry/neuralSpring` | 577 | 164,912 | 5.5 MB |

`toadStool`, `bearDog`, `songBird`, and `nestGate` together are 2,153,935 lines. That is 39% of the living rust.

## Where the other kinds sit

Python, by living lines:

| Repo | Files | Lines |
|------|------:|------:|
| `ecoPrimals/hud` | 142 | 48,031 |
| `protoKarya/Gaia` | 334 | 47,952 |
| `protoKarya/sporePrint` | 135 | 45,696 |
| `syntheticChemistry/hotSpring` | 77 | 24,670 |
| `syntheticChemistry/neuralSpring` | 95 | 24,483 |
| `syntheticChemistry/airSpring` | 76 | 23,562 |

HTML, by living lines:

| Repo | Files | Lines | Volume |
|------|------:|------:|-------:|
| `ecoPrimals/hud` | 915 | 219,015 | 31.6 MB |
| `defendDetroit/publicRecord` | 451 | 97,285 | 11.4 MB |
| `protoKarya/Gaia` | 215 | 87,345 | 4.7 MB |
| `ecoPrimals/wateringHole` | 76 | 14,804 | 1.1 MB |

CSS never piles up. The largest shelves are Gaia (9 files, 2,218 lines) and hud (14 files, 2,208 lines).

## Long files

The longest rust files are inside `protoKarya/amoeba`, the RustDesk fork. Fifteen of them are over 1,800 lines. The longest is `src/server/connection.rs` at 7,876 lines. A wave spent inside that fork is a fork wave.

The same spring file is checked out three times:

| Lines | Copies |
|------:|--------|
| 3,529 | `syntheticChemistry/hotSpring/control/plumed_nest/nest-validate/src/main.rs`, and the same path under `ecoPrimals/hud/site/public/sporeprint/commons/` and `protoKarya/sporePrint/static/commons/` |
| 1,846 | `syntheticChemistry/benchScale/src/io_surface/stone_book.rs`, and the same path under hud and sporePrint |

Other long files that are one body:

| Lines | File |
|------:|------|
| 3,730 | `protoKarya/Gaia/static/senses.html` |
| 3,547 | `ecoPrimals/hud/site/public/publications/science-2026-10-26.html` |
| 2,879 | `protoKarya/cellMembrane/deploy/golgi/scripts/scan_sweep_sort.py` |
| 2,875 | `ecoPrimals/hud/site/public/neutron/core.html` |
| 2,869 | `ecoPrimals/hud/site/public/core/index.html` |
| 2,059 | `ecoPrimals/petalTongue/crates/spore-words/src/wordlist.rs` |
| 1,921 | `ecoPrimals/songBird/crates/songbird-http-client/src/lineage.rs` |

`Gaia/hud/site/public/index.html` and `ecoPrimals/hud/site/public/index.html` are the same length, 1,936 and 1,938 lines.

## Where the next wave pays

1. The four heavy primals: `toadStool`, `bearDog`, `songBird`, `nestGate`.
2. The three heavy springs: `hotSpring`, `wetSpring`, `neuralSpring`.
3. The copied nests. One `main.rs` and one `stone_book.rs` should have one home before anyone rewrites them in three trees.
4. Python on `hud`, `Gaia`, and `sporePrint`. The one long script is `cellMembrane` `scan_sweep_sort.py`.
5. HTML on `hud`, then the twin pages in Gaia. CSS does not need a wave.
6. `sporeGarden` is 8,744 rust lines. The growth bench is not where the mass is.

## Nucleus, 2 December 2026

The order after this census was to evolve non-Rust into Rust, using the primals, and to nucleate on a 20% reduction. `sporeGarden/footPrint` stays TypeScript. That is rustScript. It was not touched.

Exact copies of one another were only 74,882 lines, 7.78% of the non-Rust base. The rest of the cut is shed skin: a rendered library the HUD was carrying, and Python the springs had already replaced.

Non-Rust base, outside footPrint, skipping `ingested/` and build dirs: 962,369 lines in 3,645 files (`.py`, `.js`, `.mjs`, `.css`, `.html`).

| What left | Lines | Why it was safe |
|-----------|------:|-----------------|
| `ecoPrimals/hud/site/public/sporeprint/` HTML, Python, JS, CSS | 175,466 | A digested copy. Articles live in `protoKarya/sporePrint` content. A one-page pointer remains. Rust files in that tree were left. |
| `protoKarya/sporePrint/static/commons/` Python that already exists at the same path under `syntheticChemistry/` | 29,648 | 96 scripts. The spring copy is the one that evolves, next to the barracuda Rust. 22 commons scripts with no spring home stayed. |

Removed 821 files, 205,114 lines. That is 21.31% of the base. The pointer page that replaced the mirror is a handful of lines and is not in that count.

What stayed, on purpose:

- footPrint TypeScript.
- Spring `control/` Python. That is the paper baseline. `airSpring` `control/fao56/penman_monteith.py` is the FAO-56 check, and `cross_validate.py` still imports it. The Rust twin is `barracuda/src/eco/evapotranspiration/penman_monteith.rs`. Retire a baseline only after the Rust tests cover the paper checks.
- Living HUD JS under `ecoPrimals/hud/site/public/js` (314 files, 138,988 lines). `gaia-globe-core.js` is behavior, not a mirror.
- Unique pages in `protoKarya/Gaia/hud`. Only 8 of those files matched the hud repo byte for byte. The other 21 are their own pages.
- `publicRecord` evidence HTML.
- Per-site CSS and JS that happen to share bytes with another site. Each site serves its own path.
- Package `__init__.py` files. An empty init is not a duplicate.

The nucleus for the next wave is the spring Python that already has a Rust twin, starting with the FAO-56 path in airSpring, then `cellMembrane` `scan_sweep_sort.py`. Do not count another HTML deletion as a port.
