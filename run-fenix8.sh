#!/bin/bash
set -e

SDK="$HOME/Library/Application Support/Garmin/ConnectIQ/Sdks/connectiq-sdk-mac-9.2.0-2026-06-09-92a1605b2"
APP="/tmp/start-trainer-fenix8-debug.prg"
DEVICE="fenix8solar47mm"

open -a "$SDK/bin/ConnectIQ.app"
sleep 5

"$SDK/bin/monkeyc" \
  -d "$DEVICE" \
  -f monkey.jungle \
  -o "$APP" \
  -y developer_key \
  -g -w

"$SDK/bin/monkeydo" "$APP" "$DEVICE"