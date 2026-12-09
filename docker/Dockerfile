# Build environment for the Stylish! firmware (STM32F103 / libmaple STM32duino core).
#
# Usage (from the repository root):
#   docker/build.sh            # builds the image if needed, compiles, writes build/
#
# The toolchain only ships x86_64 Linux binaries, so the image is amd64
# (runs under emulation on Apple Silicon).
FROM debian:bookworm-slim

ARG ARDUINO_CLI_VERSION=1.1.1
ARG ARDUINO_STM32_REF=master
ARG MOZZI_VERSION=1.1.0

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl git python3 \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://github.com/arduino/arduino-cli/releases/download/v${ARDUINO_CLI_VERSION}/arduino-cli_${ARDUINO_CLI_VERSION}_Linux_64bit.tar.gz" \
    | tar -xz -C /usr/local/bin arduino-cli

ENV ARDUINO_DIRECTORIES_USER=/arduino
ENV ARDUINO_DIRECTORIES_DATA=/arduino-data

# The libmaple core borrows the ARM compiler from the Arduino SAM package.
RUN arduino-cli core update-index \
 && arduino-cli core install arduino:sam

# Roger Clark's STM32duino core (libmaple), installed as a sketchbook hardware folder.
RUN git clone --depth 1 --branch "${ARDUINO_STM32_REF}" \
      https://github.com/rogerclarkmelbourne/Arduino_STM32.git /arduino/hardware/Arduino_STM32

RUN arduino-cli lib update-index \
 && arduino-cli lib install "Mozzi@${MOZZI_VERSION}"
# USBComposite and WS2812B ship with the Arduino_STM32 core.

WORKDIR /src
