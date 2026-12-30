#!/usr/bin/env bash

flutter build apk \
    --release \
    --split-per-abi \
    --obfuscate \
    --split-debug-info=out/android \
    --extra-gen-snapshot-options=--save-obfuscation-map=out/android/map.json
