#!/bin/bash
# Compila e (opcionalmente) executa o DropBlocks no Linux.
#   ./compile-linux.sh        so compila
#   ./compile-linux.sh run    compila e executa
# Requisitos: g++, make, libsdl2-dev  (sudo apt install build-essential libsdl2-dev)
set -euo pipefail
cd "$(dirname "$0")"
command -v sdl2-config >/dev/null || { echo "Erro: libsdl2-dev nao instalado (sudo apt install libsdl2-dev)"; exit 1; }
make -j"$(nproc)" dropblocks
[ "${1:-}" = "run" ] && exec make run
echo "OK: ./dropblocks"
