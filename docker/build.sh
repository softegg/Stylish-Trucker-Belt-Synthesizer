#!/usr/bin/env bash
# Compile src/Stylish in Docker. Output: build/Stylish.pde.bin (flash with dfu-util).
#
#   docker/build.sh              # USB MIDI firmware (default)
#   docker/build.sh --no-midi    # original serial-only firmware
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="stylish-belt-synth-build"
FQBN="Arduino_STM32:STM32F1:genericSTM32F103C:device_variant=STM32F103CB,upload_method=DFUUploadMethod"

EXTRA_FLAGS=()
OUT="build"
if [[ "${1:-}" == "--no-midi" ]]; then
  EXTRA_FLAGS=(--build-property "compiler.cpp.extra_flags=-DUSB_MIDI_DISABLED")
  OUT="build-no-midi"
fi

docker build --platform linux/amd64 -t "$IMAGE" "$ROOT/docker"

docker run --rm --platform linux/amd64 \
  -v "$ROOT:/src" \
  "$IMAGE" \
  arduino-cli compile --fqbn "$FQBN" --warnings default \
    ${EXTRA_FLAGS[@]+"${EXTRA_FLAGS[@]}"} \
    --output-dir "/src/$OUT" \
    /src/src/Stylish

echo "Firmware written to $ROOT/$OUT/"
