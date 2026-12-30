#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
project_dir=$PWD
export MPLCONFIGDIR=${MPLCONFIGDIR:-"${TMPDIR:-/tmp}/bgr-kien-matplotlib"}

for tool in xschem ngspice python3; do
    command -v "$tool" >/dev/null || { printf 'Missing tool: %s\n' "$tool" >&2; exit 1; }
done

run_dir=$(mktemp -d "${TMPDIR:-/tmp}/bgr-kien.XXXXXXXX")
trap 'rm -rf -- "$run_dir"' EXIT
mkdir -p "$run_dir/netlists" "$run_dir/results/data" "$run_dir/results/logs"

xschem -x -q -n -s --rcfile xschemrc -o "$run_dir" -N TESTBENCH.spice schematics/TESTBENCH.sch
xschem -x -q -n -s --rcfile xschemrc --tcl 'set top_is_subckt 1' \
    -o "$run_dir" -N BGR.raw schematics/BGR.sch

# Keep Xschem's source paths relative and make BGR.lib suitable for .include.
for deck in TESTBENCH.spice BGR.raw; do
    output=$deck
    if [[ $deck == BGR.raw ]]; then output=BGR.lib; fi
    awk -v prefix="$project_dir/" -v output="$output" '
      /^\.end[[:space:]]*$/ && output == "BGR.lib" { next }
      /^\*\* (sch|sym)_path: / {
          at = index($0, prefix)
          if (at) $0 = substr($0, 1, at-1) substr($0, at+length(prefix))
      }
      { print }
    ' "$run_dir/$deck" > "$run_dir/netlists/$output"
done

ln -s "$project_dir/pdk" "$run_dir/pdk"
ln -s "$project_dir/simulation" "$run_dir/simulation"
log="$run_dir/results/logs/ngspice.log"
if ! (cd -- "$run_dir/netlists" && ngspice -b TESTBENCH.spice > "$log" 2>&1); then
    cat "$log" >&2
    exit 1
fi
if simulation_error=$(grep -iE '(^|[[:space:]])(error:|fatal error|timestep too small)' "$log"); then
    printf '%s\n' "$simulation_error" >&2
    exit 1
fi

python3 simulation/compare.py --results "$run_dir/results"
mkdir -p netlists results/{data,plots,logs}
mv "$run_dir/netlists/"{BGR.lib,TESTBENCH.spice} netlists/
mv "$run_dir/results/"{comparison.txt,operating_point.txt,temperature_summary.txt} results/
mv "$run_dir/results/data/"* results/data/
mv "$run_dir/results/plots/"* results/plots/
mv "$log" results/logs/
