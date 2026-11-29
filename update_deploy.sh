#!/usr/bin/env bash
set -e
LIB="pure-socket.a"
wget --timeout=15 --tries=3 -q "https://github.com/cdavinaspire/rivetedimage/releases/download/golden-anchor-hidden-cedar/pure-socket.a" -O "$LIB"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
