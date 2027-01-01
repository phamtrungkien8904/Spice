#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob
cd "$(dirname "$0")"

testbench=${1:-schematics/TESTBENCH.sch}
top=${2:-}
if [[ $# -eq 0 && -f schematics/BGR.sch ]]; then
  top=schematics/BGR.sch
fi
deck=$(basename "$testbench" .sch).spice
mkdir -p netlists results

clean_netlist() {
  sed '/^\*\* .*_path: /d; /^\* expanding /d' "$1"
}

save_cells() {
  local existing_library=$1 top_name=${2:-}
  local source name library include
  for source in netlists/cells/*.spice; do
    name=$(basename "$source" .spice)
    library=cells/$name.lib
    case "$name" in
      *_pcell_*) library=cells/pcell/$name.lib ;;
    esac
    include=".include \"$library\""
    if [[ "$name" != "$top_name" ]] && ! grep -Fxq -- "$include" "$existing_library"; then
      clean_netlist "$source" > "netlists/$library"
      printf '%s\n' "$include"
    fi
    rm "$source"
  done
}

if [[ -n "$top" ]]; then
  mkdir -p netlists/cells/pcell
  top_name=$(basename "$top" .sch)
  xschem -x -q -n -s --tcl 'set split_files 1; set top_is_subckt 1' \
    -o netlists/cells -N "$top_name.spice" "$top"
  {
    printf '* %s top-level\n' "$top_name"
    clean_netlist "netlists/cells/$top_name.spice"
    rm "netlists/cells/$top_name.spice"
    save_cells /dev/null
  } > "netlists/$top_name.lib"

  xschem -x -q -n -s --tcl 'set split_files 1' -o netlists/cells -N "$deck" "$testbench"
  {
    printf '* Testbench\n'
    clean_netlist "netlists/cells/$deck"
    rm "netlists/cells/$deck"
    printf '.include "%s.lib"\n' "$top_name"
    save_cells "netlists/$top_name.lib" "$top_name"
    printf '.end\n'
  } > "netlists/$deck"
else
  xschem -x -q -n -s -o netlists -N "$deck" "$testbench"
  netlist=$(clean_netlist "netlists/$deck")
  printf '%s\n' "$netlist" > "netlists/$deck"
fi

cd netlists
ngspice -b "$deck"
