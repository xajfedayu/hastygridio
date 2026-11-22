#!/usr/bin/env bash
set -e
REPO="xajfedayu/hastygridio"
LIB="turning-canopy.a"
URL="https://github.com/${REPO}/releases/download/bright-forest-golden-forest/${LIB}"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "$URL"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app
