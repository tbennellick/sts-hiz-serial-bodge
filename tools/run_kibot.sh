#!/usr/bin/env bash

set -ex

if [[ $# -lt 2 ]]; then
	echo "Usage: $0 DESIGN OUTDIR"
	exit 1
fi

export DESIGN="$1"
export BUILDNO="${BUILDNO:-dev}"  # Use 'dev' as the buildno if the enviornment variable isn't set
export REVISION="$(git describe --always --match "${DESIGN}/*")"
OUTDIR="$2"

echo "Building '${DESIGN}' with revision '${REVISION}' (build number '${BUILDNO}') into '${OUTDIR}'"

shift 2

mkdir -p ${OUTDIR}/${DESIGN}

# Create/update a branch that KiBot uses to diff this design to its latest release
# --abbrev=0 returns the latest tag matching the pattern
git branch -f kibot_latest_release_for_diff $(git describe --always --match "${DESIGN}/*" --abbrev=0)

kibot -A -v -d "${OUTDIR}/${DESIGN}" -c "${DESIGN}/board/kibot.kibot.yaml" -e "${DESIGN}/board/${DESIGN}.kicad_sch" -b "${DESIGN}/board/${DESIGN}.kicad_pcb" $@
