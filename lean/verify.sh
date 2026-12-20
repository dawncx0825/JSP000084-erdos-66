#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-3}"
lake build
lake env lean -DwarningAsError=true JSP084/Audit.lean
lake env leanchecker --verbose Erdos66 FormalConjecturesForMathlib FormalConjectures JSP084
