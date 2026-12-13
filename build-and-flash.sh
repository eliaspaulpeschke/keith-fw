#!/bin/bash
set -e

COM_PORT=/dev/ttyACM0


cargo build --release
arm-none-eabi-objcopy -O ihex target/thumbv7em-none-eabihf/release/keith-fw target/keith-fw.hex
adafruit-nrfutil dfu genpkg --dev-type 0x0052 --sd-req 0x0123 --application target/keith-fw.hex target/keith-fw.zip
adafruit-nrfutil --verbose dfu serial -pkg target/keith-fw.zip -p $COM_PORT -b 115200 --singlebank
