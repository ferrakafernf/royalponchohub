#!/usr/bin/env bash
set -e
REPO="ferrakafernf/royalponchohub"
LIB="foam-meadow.a"
URL="https://github.com/${REPO}/releases/download/calm-badger-cosmic-garden/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ -std=c++17 -pthread -O2 main.cpp "$LIB" -o app && ./app
