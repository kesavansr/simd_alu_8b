#!/bin/bash
# Common settings for simd_tapeout_final (SCL 1.2 um C1D, alu).
STEPS=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
DES=$(dirname "$STEPS")
NAME=alu

SCL="$DES/pdk/my_dtech/Open_Source_SCL_1.2micron_PDK_digital/open_source_scl_c1d/open_pdks"
export SCL
export C1D="$SCL/sclc1d/digital_c1d"
R="$DES/runs/RUN"
L="$R/logs"
mkdir -p "$R/results/"{floorplan,placement,cts,routing,spef,sta,prelay_sim,postlay_sim} "$L" "$R/reports"

export DESIGN_DIR="$DES"
export DESIGN_NAME="$NAME"
export DESIGN_TOP_CELL_NAME="$NAME"
export PDK_ROOT="$SCL"
export PDK="sclc1d"
export CLOCK_PERIOD="${CLOCK_PERIOD:-25.0}"
export NETLIST="${NETLIST:-$DES/syn/alu_syn.v}"
export SDC="${SDC:-$DES/src/alu.sdc}"
IMG="ghcr.io/the-openroad-project/openlane:ff5509f65b17bfa4068d5336495ab1718987ff69-amd64"

ol_run() {
  docker run --rm -v "$DES:$DES" -w "$DES" \
    -e DESIGN_DIR -e DESIGN_NAME -e DESIGN_TOP_CELL_NAME -e PDK_ROOT -e PDK \
    -e CLOCK_PERIOD -e NETLIST -e SDC \
    --user $(id -u):$(id -g) "$IMG" bash -c "$1"
}

die() { echo "*** STEP FAILED: $1"; [ -n "$2" ] && echo "    see log: $2"; exit 1; }
ok()  { echo "  OK  $1"; }

