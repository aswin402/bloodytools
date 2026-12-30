# bloodytools — Native Blood Zero-Dependency ToolLattice Engine

default:
    @just --list

test:
    blood test

check:
    blood check

lint:
    blood lint

build:
    blood build -o bloodytools

release:
    blood build --opt 3 --lto full -o bloodytools

bench:
    blood bench

cdylib:
    mkdir -p include
    blood build --emit cdylib --emit-header include/bloodytools.h --opt 3 --lto full -o libbloodytools.so

wasm:
    blood build --emit cdylib --target wasm32-unknown-unknown --opt z --lto full -o bloodytools.wasm

eval-ffi: cdylib
    python3 examples/python_ffi_demo.py

eval-wasm: wasm
    node examples/wasm_edge_demo.mjs
    bun examples/wasm_edge_demo.mjs

run-all: release
    ./bloodytools all

run-evals: release
    ./bloodytools eval-all

demo: release
    ./bloodytools demo

tui catalog="500": release
    ./bloodytools tui {{catalog}}

serve bind="127.0.0.1:8787" catalog="60": release
    ./bloodytools serve --bind {{bind}} --catalog {{catalog}}
