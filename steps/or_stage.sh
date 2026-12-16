#!/bin/bash
# Runs inside the OpenLane container: or_stage.sh <logname> <script.tcl>
cd "$DESIGN_DIR" || exit 1
mkdir -p runs/RUN/logs
openroad -exit "$2" > "runs/RUN/logs/$1.log" 2>&1
rc=$?
if grep -q "\[ERROR\|^Error:" "runs/RUN/logs/$1.log"; then
  grep "\[ERROR\|^Error:" "runs/RUN/logs/$1.log"
  exit 1
fi
exit $rc

