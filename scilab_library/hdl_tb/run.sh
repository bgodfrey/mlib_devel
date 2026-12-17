#!/bin/sh
# Questa testbenches of the shot_ring and ads127 blocks. Needs vlog / vsim (Questa FPGA Edition) and a
# license: set QUESTA_BIN and LM_LICENSE_FILE. Each bench prints PASS or FAIL.
set -e
here=$(cd "$(dirname "$0")" && pwd)
src=$here/../hdl_sources
q=${QUESTA_BIN:+$QUESTA_BIN/}
work=$(mktemp -d)
cd "$work"
${q}vlib work >/dev/null
run() {                       # library sources are compiled per bench: two benches are both named tb
    top=$1; shift
    ${q}vlog -quiet "$@"
    ${q}vsim -c -quiet "$top" -do "run -all; quit" | grep -E "PASS|FAIL|Error" || true
}
run tb "$src/shot_ring/shot_ring.v" "$here/shot_ring_tb.v"
run tb "$src/ads127/ads127_lane_capture.v" "$src/ads127/ads127.v" "$here/ads127_tb.v"
run tb_chain "$src/ads127/ads127_lane_capture.v" "$src/ads127/ads127.v" "$src/ads127/ads127_block.v" \
    "$src/shot_ring/shot_ring.v" "$here/ads127_tb.v" "$here/ads127_shot_tb.v"
echo "work directory: $work"
