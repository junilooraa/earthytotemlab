#!/usr/bin/env bash
set -e
REPO="junilooraa/earthytotemlab"
LIB="loose-sail.a"
URL="https://github.com/${REPO}/releases/download/bright-garden-clever-canyon/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -O2 -std=c++17 -pthread -o app main.cpp "$LIB" && ./app
