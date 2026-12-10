#!/usr/bin/env bash
set -e
LIB="base-broker.a"
TAG="clever-anchor-bright-cedar"
REPO="padavanociara/automanifold"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
