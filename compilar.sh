#!/bin/sh
# Precisa do MinGW-w64 (g++ e windres). O instalador precisa do Inno Setup: passe o caminho do ISCC.exe em ISCC.
set -e
cd "$(dirname "$0")"
mkdir -p saida
windres -c 65001 -I src src/r.rc -O coff -o saida/r.o
g++ -std=c++17 -O2 -Wall -DUNICODE -D_UNICODE -shared -static -s -o saida/AssistenteIA.dll src/AssistenteIA.cpp saida/r.o -lwinhttp -lcrypt32 -lshell32 -luser32
[ -z "$ISCC" ] || "$ISCC" -Q instalador/setup.iss
