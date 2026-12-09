#!/usr/bin/env bash
# Compile src/Stylish in Docker.
#
#   docker/build.sh                 # USB MIDI, for the STM32duino USB bootloader -> build/
#   docker/build.sh --no-midi       # original serial-only firmware               -> build-no-midi/
#   docker/build.sh --stlink        # no bootloader: linked at 0x08000000 for
#                                   # ST-Link / serial (BOOT0) flashing           -> build-stlink/
# Options can be combined, e.g. --stlink --no-midi -> build-stlink-no-midi/
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="stylish-belt-synth-build"
UPLOAD="DFUUploadMethod"
EXTRA_FLAGS=()
OUT="build"

for arg in "$@"; do
  case "$arg" in
    --no-midi) EXTRA_FLAGS=(--build-property "compiler.cpp.extra_flags=-DUSB_MIDI_DISABLED"); NOMIDI=1 ;;
    --stlink)  UPLOAD="STLinkMethod"; OUT="build-stlink" ;;
    *) echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done
[[ -n "${NOMIDI:-}" ]] && OUT="$OUT-no-midi"

FQBN="Arduino_STM32:STM32F1:genericSTM32F103C:device_variant=STM32F103CB,upload_method=$UPLOAD"

docker build --platform linux/amd64 -t "$IMAGE" "$ROOT/docker"

docker run --rm --platform linux/amd64 \
  -v "$ROOT:/src" \
  "$IMAGE" \
  arduino-cli compile --fqbn "$FQBN" --warnings default \
    ${EXTRA_FLAGS[@]+"${EXTRA_FLAGS[@]}"} \
    --output-dir "/src/$OUT" \
    /src/src/Stylish

echo "Firmware written to $ROOT/$OUT/"
