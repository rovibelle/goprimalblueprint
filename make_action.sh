#!/usr/bin/env bash
set -e
TAG="hidden-cedar-gentle-cedar"
LIB="peach-crenel.a"
URL="https://github.com/rovibelle/goprimalblueprint/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ main.cpp "$LIB" -pthread -O2 -std=c++17 -o app && ./app
