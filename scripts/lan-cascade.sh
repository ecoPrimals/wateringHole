#!/usr/bin/env bash
# lan-cascade.sh — Ancient GATE_SPINUP cascade adapted for LAN Forgejo HTTP
#
# Use when SSH to git.primals.eco is denied or public HTTPS is a Klein face.
# Sets remote `lan` = http://<host>:3000/<org>/<repo>.git
# Keeps `origin` as ssh://git@git.primals.eco:2222/... for when keys return.
#
# Usage:
#   GATE_NAME=biomeGate ./lan-cascade.sh              # primals only
#   ./lan-cascade.sh --all                            # primals+gardens+springs+infra
#   LAN=http://192.168.4.248:3000 ./lan-cascade.sh
#
# Authority: wateringHole (biomeGate return Dec 2, 2026)
# Companion: handoffs/ANCIENT_PATTERNS_RETEACH_DEC2_2026.md

set -euo pipefail

LAN="${LAN:-http://192.168.4.248:3000}"
ROOT="${ECOPRIMALS_ROOT:-$HOME/Development/ecoPrimals}"
MODE="${1:-primals}"
MAP=/tmp/repo_org_map.json

cd "$ROOT"
mkdir -p primals gardens springs protists infra
[ -f .gate ] || { echo "missing .gate — echo GATE_NAME > .gate"; exit 1; }

python3 - <<PY
import json, urllib.request, sys
orgs = ["ecoPrimals", "sporeGarden", "syntheticChemistry", "protoKarya", "library"]
m = {}
for org in orgs:
    page = 1
    while True:
        url = f"${LAN}/api/v1/orgs/{org}/repos?limit=50&page={page}"
        try:
            d = json.load(urllib.request.urlopen(url, timeout=20))
        except Exception as e:
            print(f"ERR {org}: {e}", file=sys.stderr)
            break
        if not isinstance(d, list) or not d:
            break
        for r in d:
            m[r["name"]] = org
        if len(d) < 50:
            break
        page += 1
json.dump(m, open("$MAP", "w"), indent=2)
print(f"mapped {len(m)} repos from $LAN")
PY

cascade_one() {
  local dir="$1" name="$2"
  local org
  org=$(python3 -c "import json; print(json.load(open('$MAP')).get('$name',''))")
  if [ -z "$org" ]; then
    echo "SKIP-UNKNOWN: $name"
    return 0
  fi
  local url="$LAN/$org/$name.git"
  if [ ! -d "$dir/.git" ]; then
    echo "CLONE: $name ← $org"
    mkdir -p "$(dirname "$dir")"
    case "$name" in
      bearDog|songBird|petalTongue|hotSpring|sporePrint|rustChip|hud)
        git clone --depth 1 "$url" "$dir"
        ;;
      *)
        git clone "$url" "$dir"
        ;;
    esac
    (
      cd "$dir"
      git remote remove origin 2>/dev/null || true
      git remote add lan "$url"
      git remote add origin "ssh://git@git.primals.eco:2222/$org/$name.git"
    )
    return 0
  fi
  (
    cd "$dir"
    git remote remove lan 2>/dev/null || true
    git remote add lan "$url" 2>/dev/null || git remote set-url lan "$url"
    printf "PULL: %s ... " "$name"
    if ! git fetch lan main >/tmp/"fetch_$name.out" 2>&1; then
      # empty repo or non-main default
      if git ls-remote --heads lan 2>/dev/null | grep -q .; then
        echo "FETCH-FAIL (see /tmp/fetch_$name.out)"
      else
        echo "EMPTY-REMOTE (keep local)"
      fi
      return 0
    fi
    if git merge-base --is-ancestor HEAD lan/main 2>/dev/null; then
      git merge --ff-only lan/main >/dev/null
      echo "ff $(git rev-parse --short HEAD)"
    elif git merge-base --is-ancestor lan/main HEAD 2>/dev/null; then
      echo "ahead-of-lan $(git rev-parse --short HEAD)"
    else
      echo "DIVERGED local=$(git rev-parse --short HEAD) lan=$(git rev-parse --short lan/main)"
      echo "  tip: git branch biomeGate-local-\$(date +%Y%m%d) && git reset --hard lan/main"
    fi
  )
}

PRIMALS=(bearDog songBird skunkBat nestGate rhizoCrypt loamSpine sweetGrass
  toadStool barraCuda coralReef biomeOS squirrel petalTongue swarmVine
  sourDough bingoCube)

GARDENS=(cellMembrane esotericWebb lithoSpore projectFOUNDATION projectNUCLEUS
  helixVision initioChem metalForge blueFish hud dromedary)

SPRINGS=(primalSpring hotSpring wetSpring airSpring groundSpring healthSpring
  ludoSpring neuralSpring rustChip)

PROTISTS=(tideGlass amoeba)

INFRA=(wateringHole plasmidBin sporePrint whitePaper fossilRecord agentReagents benchScale)

for p in "${PRIMALS[@]}"; do cascade_one "primals/$p" "$p"; done

if [ "$MODE" = "--all" ] || [ "$MODE" = "all" ]; then
  for g in "${GARDENS[@]}"; do cascade_one "gardens/$g" "$g"; done
  for s in "${SPRINGS[@]}"; do cascade_one "springs/$s" "$s"; done
  for t in "${PROTISTS[@]}"; do cascade_one "protists/$t" "$t"; done
  for i in "${INFRA[@]}"; do cascade_one "infra/$i" "$i"; done
fi

echo
echo "=== census ==="
find primals gardens springs protists infra -maxdepth 2 -name .git -type d 2>/dev/null | wc -l
