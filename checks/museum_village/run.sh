#!/usr/bin/env bash
# Runs the museum_village checks headless with isolated Godot user dirs.
# usage: checks/museum_village/run.sh [test_name ...]   (default: all)
# `sync_assets` is the Python test of tools/sync_assets.py anchor normalisation (checks/sync_assets), not a Godot test.
# The engine comes from $GODOT, else .runs/tools/Godot_v4.5.1-stable_linux.x86_64, else `godot` on PATH.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
if [[ "$*" == "sync_assets" ]]; then exec python3 -m unittest discover -s "$here/checks/sync_assets"; fi   # needs no engine
godot="${GODOT:-}"
if [[ -z "$godot" ]]; then
  if [[ -x "$here/.runs/tools/Godot_v4.5.1-stable_linux.x86_64" ]]; then godot="$here/.runs/tools/Godot_v4.5.1-stable_linux.x86_64"; else godot="$(command -v godot)"; fi
fi
state="$(mktemp -d)"
trap 'rm -rf "$state"' EXIT
mkdir -p "$state/data" "$state/config" "$state/cache"
export XDG_DATA_HOME="$state/data" XDG_CONFIG_HOME="$state/config" XDG_CACHE_HOME="$state/cache"
cd "$here"
report_time() {
  local elapsed=$((SECONDS - started))
  printf 'Timing %s: %ss\n' "$1" "$elapsed"
  if [[ -n "${GITHUB_STEP_SUMMARY:-}" ]]; then
    printf '| %s | %s |\n' "$1" "$elapsed" >> "$GITHUB_STEP_SUMMARY"
  fi
}
if [[ -n "${GITHUB_STEP_SUMMARY:-}" ]]; then
  printf '### Museum timings\n\n| Step | Seconds |\n| --- | ---: |\n' >> "$GITHUB_STEP_SUMMARY"
fi
started=$SECONDS
"$godot" --headless --path . --import --quit >/dev/null 2>&1      # first pass extracts the model textures
"$godot" --headless --path . --import --quit >/dev/null 2>&1      # second pass: scenes pick them up
report_time "Asset import (both passes)"
# The default and CI exercise the current release. --all opts into the archived registry.
profile=(-- --test-all-epochs)
tests=("$@")
if (( $# == 0 )) || [[ "${1:-}" == "--mini" ]]; then
  profile=(-- --test-mini)
  # Approximately balanced by measured Mini timings. The default runs both.
  scene=(sync_assets data child_watch shared_landscape mini_oaks mini_house_repairs ui lighting sky)
  simulation=(core budget boundary plough_team ambient spatial_sound camera object_view weather season)
  case "${2:-}" in
    scene) tests=("${scene[@]}") ;;
    simulation) tests=("${simulation[@]}") ;;
    "") tests=("${scene[@]}" "${simulation[@]}") ;;
    *) echo "Unknown Mini test group: $2" >&2; exit 2 ;;
  esac
elif [[ "$1" == "--all" ]]; then
  tests=()
fi
if (( ${#tests[@]} == 0 )); then tests=(sync_assets core epoch transition data data_epoch2 ene_village structures med_objects draft_epochs high_medieval high_medieval_assets high_medieval_crafts high_medieval_hearth high_medieval_homesteads high_medieval_transition slav_import slav_village slav_homesteads slav_crafts slav_exhibits slav_transition slav_contacts slav_lights people child_watch budget terrain shared_landscape mini_oaks mini_house_repairs twin_crowns_walk boundary view plough_team observer_layout ui guards sound ambient spatial_sound camera object_view weather lighting season sky); fi
status=0
if [[ "${1:-}" == "--all" ]]; then tests+=(ene_epoch); fi
for name in "${tests[@]}"; do
  started=$SECONDS
  if [[ "$name" == "sync_assets" ]]; then
    set +e
    out="$(python3 -m unittest discover -s "$here/checks/sync_assets" 2>&1)"
    code=$?
    set -e
    printf 'sync_assets: %s\n' "$(printf '%s\n' "$out" | tail -1)"
    if [[ $code -ne 0 ]]; then printf '%s\n' "$out" >&2; printf 'exit %s from sync_assets\n' "$code" >&2; status=1; fi
    report_time "$name"
    continue
  fi
  set +e
  timing=()
  if [[ "$name" == "twin_crowns_walk" ]]; then timing=(--fixed-fps 60); fi
  out="$(timeout 120 "$godot" --headless --path . "${timing[@]}" --script "res://checks/museum_village/test_$name.gd" "${profile[@]}" 2>&1)"
  code=$?
  set -e
  printf '%s\n' "$out" | grep -vE '^(Godot Engine|[[:space:]]*$)' || true
  if [[ $code -ne 0 ]]; then printf 'exit %s from test_%s\n' "$code" "$name" >&2; status=1; fi
  report_time "$name"
done
exit $status
