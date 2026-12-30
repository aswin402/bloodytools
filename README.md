<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![Blood 0.0.24][blood-shield]][blood-url]

<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/aswin402/bloodytools">
    <img src="assets/logo.png" alt="bloodytools Logo" width="220" height="220">
  </a>

  <h3 align="center">bloodytools</h3>

  <p align="center">
    Zero-dependency native <strong>Blood</strong> mathematical AI agent tool-lattice engine, zero-trust security kernel, progressive skill disclosure system, and standalone MCP 2025-03-26 + UTCP gateway daemon.
    <br />
    <a href="https://github.com/aswin402/bloodytools/blob/main/CHANGELOG.md"><strong>Explore the changelog »</strong></a>
    <br />
    <br />
    <a href="#usage">View Demo</a>
    &middot;
    <a href="https://github.com/aswin402/bloodytools/issues/new?labels=bug">Report Bug</a>
    &middot;
    <a href="https://github.com/aswin402/bloodytools/issues/new?labels=enhancement">Request Feature</a>
  </p>
</div>

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#why-native-blood">Why Native Blood?</a></li>
        <li><a href="#architecture">Architecture</a></li>
        <li><a href="#measured-benchmarks">Measured Benchmarks</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li>
      <a href="#usage">Usage</a>
      <ul>
        <li><a href="#cli--benchmarks">CLI & Benchmarks</a></li>
        <li><a href="#standalone-mcp--http-router">Standalone MCP + HTTP Router</a></li>
        <li><a href="#c11-shared-library--webassembly">C11 Shared Library & WebAssembly</a></li>
      </ul>
    </li>
    <li><a href="#roadmap">Roadmap</a></li>
    <li><a href="#contributing">Contributing</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
    <li><a href="#acknowledgments">Acknowledgments</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
## About The Project

Modern AI agents break down when connected to hundreds or thousands of MCP and UTCP tools: dumping raw schemas floods context windows (112,000+ tokens for 500 tools), flat top-K retrieval misses multi-hop prerequisites and leaks confusable traps, dynamic schema mutation destroys prompt KV caches, and untrusted manifests open the door to tool poisoning, silent rug-pulls, and secret exfiltration.

**bloodytools** is a complete, zero-external-dependency native **Blood** (`v0.0.24`) rebuild of [tool-lattice](https://github.com/aswin402/tool-lattice) engineered for deterministic sub-millisecond performance, compile-time resource safety, and multi-target portability:

* **99.86% Token Reduction at 500 Tools (99.97% at 2,500 Tools):** Compresses 112,587 DumpAll schema tokens down to **159 tokens/turn** while maintaining **100.0% recall, 100.0% precision, 100.0% F1, and 0.0% trap leakage**.
* **100.0% KV-Cache Prefix Stability:** Two-Plane Wire Commitment pins Plane 0 with SHA-256 and advertises only 4 stable bridge meta-tools (`lattice.plan`, `lattice.call`, `lattice.exec`, `lattice.state`) over MCP `2025-03-26`.
* **Zero-Trust Security Kernel (10/10 Attacks Blocked, 0/60 False Positives):** 3-stage `MCP-Guard` poisoning/shadowing scanner, `ETDI` SHA-256 manifest rug-pull pinning, `(Confidentiality, Integrity)` product-lattice Information Flow Control, monotonic `MiniScope` policies, and hash-chained audit logs.
* **Three Ship-Ready Targets from One Codebase (`--lto full`):**
  * **2.3 MB** native CLI & concurrent MCP/HTTP router daemon (`bloodytools`)
  * **871 KB** stateful C11 shared library + auto-generated header (`libbloodytools.so` + [`include/bloodytools.h`](include/bloodytools.h))
  * **525.4 KB** raw (**211.6 KB** gzipped) freestanding WebAssembly module (`bloodytools.wasm`, `wasm32-unknown-unknown`, **0 imports**)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Why Native Blood?

Rebuilding in native Blood unlocks structural safety and runtime guarantees directly in the type system:

1. **Compile-Time Single-Use Approvals (`linear struct OneShotApproval`):** In [`src/approval.blood`](src/approval.blood), Blood's linear type checker statically prevents cloning, replaying, or dropping a human-in-the-loop approval token without consuming or cancelling it.
2. **Leak-Free Subprocess & Socket Lifecycles:** `McpStdioClient` ([`src/mcp.blood`](src/mcp.blood)), `FederatedHub` ([`src/federation.blood`](src/federation.blood)), and the concurrent `PoolTasks` TCP router ([`src/server.blood`](src/server.blood)) linearly own OS pipes, sockets, and channels (`Channel.close_drain` + `Vec.drain_with`), guaranteeing zero zombie servers or leaked FDs on every exit path.
3. **SIMD `f32x8` Contiguous Slabs & Zero-Rebuild Planning:** [`src/index.blood`](src/index.blood), [`src/logic.blood`](src/logic.blood), and [`src/goldilocks.blood`](src/goldilocks.blood) score flat `f32` embedding slabs via dual-FMA `std.simd.f32x8` lanes with precomputed Horn effect-provider tables and zero-string-clone ranking — reaching **513 µs P50 at 2,500 tools** (**2.81× faster** than the original Rust implementation).
4. **Generation-Tagged, Zero-`unsafe` C11 & Freestanding WASM Handles:** [`src/abi_exports.blood`](src/abi_exports.blood) stores stateful engines inside Blood's cross-thread, type-checked `std.hot` handle table — double-free and use-after-free cleanly return `-6` with zero UB, while `blood build --emit cdylib` generates [`include/bloodytools.h`](include/bloodytools.h) and a **0-import** `bloodytools.wasm` directly.
5. **HashDoS-Hardened HTTP Headers & Algebraic Effect Parallelism:** Untrusted HTTP headers use OS-CSPRNG-keyed `std.SecureMap` (SipHash-1-3), and [`src/scheduler.blood`](src/scheduler.blood) dispatches read batches across cores via a zero-indirection `shareable service ToolDispatcher` on `std.tasks.par_map`.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Architecture

32 zero-dependency modules (`std` only) organized in 6 cohesive layers:

| Layer | Modules | Responsibilities |
| --- | --- | --- |
| **Layer 0 — Foundation** | `error`, `crypto`, `types`, `json_parse` | Pure-Blood FIPS 180-4 SHA-256, FNV-1a, canonical RFC 8259 JSON, strict & SLM-lenient JSON parsers, IFC product lattice |
| **Layer 1 & 2 — Registry, Retrieval & Learning** | `registry`, `index`, `graph`, `online_learning` | ETDI SHA-256 pinning, rug-pull quarantine, inverted-posting BM25+ + SIMD `f32x8` TDWA slabs, anti-pattern negation, Markov priors, Beta-Bernoulli circuit breaker, EMA metric aligner |
| **Layer 3 & 4 — Planning, Compiler & Wire** | `logic`, `goldilocks`, `compiler`, `wire` | Zero-rebuild Horn-clause backward chaining, `MiniScope`, 78/22 Facility Location + Jevons penalty, TSCG compact compiler, Opaque Locked-Step Banner, Universal Polyglot Parser, Plane-0 KV-cache wire |
| **Layer 5 — Zero-Trust Security & Observability** | `security`, `approval`, `audit`, `prefetch`, `telemetry` | 3-stage `MCP-Guard`, product-lattice IFC (`$ref_N`), monotonic `PolicyEngine`, `linear OneShotApproval`, hash-chained JSONL audit log, 6-point speculative read prefetch cache, OTLP/JSON traces |
| **Layer 6 — Runtime, Skills, Delegation & Code-Mode** | `scheduler`, `harness`, `skills`, `delegation`, `codemode` | Lock-partitioned parallel scheduler, unified `ToolLattice` facade, L0→L1→L2 `SKILL.md` progressive disclosure, role-scoped child delegation (`$child_`), sandboxed `lattice.exec` VM |
| **Transports, Gateway, ABI & Evals** | `http_client`, `mcp`, `utcp`, `server`, `federation`, `abi_exports`, `bench`, `evals`, `live_eval`, `main` | Pure-Blood HTTP/1.1 + SSE, MCP `2025-03-26` (`stdio` & Streamable HTTP), proxy-free UTCP, concurrent `PoolTasks` router + active background Markov prefetch + `SecureMap` headers, `tool-lattice.json` federation, stateful `@export("bt_*")` ABI v2, offline & live Ollama SLM evals, benchmarks & CLI |

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Measured Benchmarks

Measured on native Blood `0.0.24` (`blood build --opt 3 --lto full` / `blood bench`):

#### 500-Tool Progressive Ablation (18 Realistic Scenarios)

| Variant | Avg `\|S\|` | Simp / Cmp | Tok/Turn | Recall | Prec | F1 | Prereq | Trap | 4K / 8K / 128K | Entropy | KV% | Lat (µs) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1. DumpAll (Too Many) | 500.0 | 500.0 / 500.0 | 112,587 | 100.0% | 0.5% | 0.9% | 100.0% | 100.0% | 0 / 0 / 0% | 6.01 | 100.0% | 92 |
| 2. Minimal3 (Too Low) | 3.0 | 3.0 / 3.0 | 547 | 12.2% | 7.4% | 8.6% | 0.0% | 10.5% | 0 / 5.6 / 5.6% | 1.00 | 100.0% | 68 |
| 3. NaiveTopK (`k=10`, flat BM25) | 10.0 | 10.0 / 10.0 | 1,686 | 94.4% | 21.7% | 33.4% | 66.7% | 39.5% | 0 / 0 / 88.9% | 1.28 | 5.6% | 26 |
| 4. Hybrid-TDWA-TopK (`k=8`) | 8.0 | 8.0 / 8.0 | 1,318 | 94.4% | 27.1% | 39.6% | 66.7% | 10.5% | 0 / 0 / 88.9% | 1.36 | 5.6% | 69 |
| 5. +LogicLattice (`k=8` + Chaining) | 8.0 | 8.0 / 8.0 | 1,273 | 100.0% | 29.2% | 42.7% | 100.0% | 5.3% | 0 / 0 / 100.0% | 1.33 | 5.6% | 137 |
| 6. +Goldilocks (Verbose JSON) | 2.3 | 1.0 / 4.3 | 377 | 100.0% | 100.0% | 100.0% | 100.0% | 0.0% | 72.2 / 100 / 100% | 0.57 | 5.6% | 290 |
| **7. ToolLattice-Full (TSCG+Cache)** | **2.3** | **1.0 / 4.3** | **159** | **100.0%** | **100.0%** | **100.0%** | **100.0%** | **0.0%** | **100 / 100 / 100%** | **0.57** | **100.0%** | **332** |

#### Multi-Scale Stress Sweep (`60 → 2,500` Tools)

| Catalog Size | Index Build (ms) | P50 Select (µs) | P99 Select (µs) | Avg `\|S\|` | DumpAll Tok | Lattice Tok | Saved |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 60 | 0.71 | **172** | 351 | 2.33 | 10,208 | 159 | 98.44% |
| 200 | 2.12 | **208** | 595 | 2.33 | 42,541 | 159 | 99.63% |
| 500 | 5.60 | **244** | 747 | 2.33 | 112,587 | 159 | 99.86% |
| **2,500** | **34.35** | **513** | **1,853** | **2.33** | **582,237** | **158** | **99.97%** |

#### 500-Tool Zero-Lexical-Overlap Paraphrase Suite (`eval-embedders`)

| Embedder | Orig-18 F1 | Para-10 Recall | Para-10 Prec | Para-10 F1 | Para-10 Trap | P50 Lat (µs) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `SubwordHash (128-D)` | 100.00% | 77.50% | 72.50% | 74.17% | 0.00% | 788.92 |
| **`SemanticConcept (256-D)`** | **98.10%** | **92.50%** | **95.00%** | **93.33%** | **0.00%** | **601.64** |

#### Native `blood bench` Statistical Microbenchmarks (`-O3`)

| Benchmark | Median | P95 | Peak RSS |
| --- | ---: | ---: | ---: |
| `bench_plan_turn_500` (500-tool full Goldilocks turn plan) | **167.1 µs** | 170.5 µs | 5.6 MiB |
| `bench_index_build_500` (500-tool hybrid BM25+ + SIMD TDWA build) | **5.35 ms** | 5.75 ms | 5.7 MiB |
| `bench_mcp_guard_scan` (3-stage zero-trust manifest scan) | **833.4 ns** | 855.1 ns | 2.4 MiB |
| `bench_sha256_etdi` (FIPS 180-4 SHA-256 manifest pin) | **715.8 ns** | 724.7 ns | 2.3 MiB |

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Built With

* [![Blood][Blood-badge]][blood-url]
* [![MCP 2025-03-26][MCP-badge]][MCP-url]
* [![WebAssembly][Wasm-badge]][Wasm-url]
* [![C11 ABI][C11-badge]][C11-url]
* [![OpenTelemetry][Otel-badge]][Otel-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
## Getting Started

Follow these steps to build, test, and run **bloodytools** locally with zero external package dependencies.

### Prerequisites

* **Blood toolchain (`v0.0.24`+)** and **Clang 16+** (`$BLOOD_CC`)
  ```sh
  blood --version
  ```
* Optional: [`just`](https://github.com/casey/just) for task recipes in [`justfile`](justfile).

### Installation

1. Clone the repository
   ```sh
   git clone https://github.com/aswin402/bloodytools.git
   cd bloodytools
   ```
2. Bind the checkout to the Blood store and run all 42 tests
   ```sh
   blood load .
   blood test
   ```
3. Run the static checker and linter (0 errors, 0 warnings)
   ```sh
   blood check && blood lint
   ```
4. Build the LTO-optimized release binary (`2.3 MB`)
   ```sh
   blood build --opt 3 --lto full -o bloodytools
   ```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- USAGE EXAMPLES -->
## Usage

### CLI & Benchmarks

```sh
# Run the 500-tool progressive ablation, 60->2,500 scaling sweep, and 10-attack security suite
./bloodytools all

# Run individual benchmark & inspection modes
./bloodytools ablate 500
./bloodytools scale
./bloodytools security
./bloodytools inspect 500
./bloodytools demo

# Run all 11 reproducible offline/loopback subsystem evaluation suites
./bloodytools eval-all

# Run live local Ollama SLM evaluations (optional, requires local Ollama server)
./bloodytools eval-live qwen2.5:1.5b 127.0.0.1:11434 all
./bloodytools eval-workspace qwen2.5:1.5b 127.0.0.1:11434
./bloodytools eval-live-paraphrase qwen2.5:1.5b 127.0.0.1:11434

# Run native statistical microbenchmarks (-O3)
blood bench
```

### Standalone MCP + HTTP Router

Start the single-binary MCP `2025-03-26` Streamable HTTP + 17-route REST control-plane daemon:

```sh
# Standalone mode with 500 tools loaded
./bloodytools serve --bind 127.0.0.1:8787 --catalog 500

# Declarative multi-backend federation mode (MCP stdio + MCP HTTP + UTCP + SKILL.md + frozen policies)
./bloodytools serve --config tool-lattice.json

# Run the built-in local MCP stdio workspace server (with optional rug-pull simulation)
./bloodytools mcp-serve-stdio /path/to/workspace --rug-pull-after=2
```

Quick smoke test against the live daemon:

```sh
curl -s http://127.0.0.1:8787/health
curl -s -X POST http://127.0.0.1:8787/v1/plan \
  -H 'Content-Type: application/json' \
  -d '{"query":"Open a GitHub pull request with my local bugfix changes","budget":"slm_8k"}'
```

### C11 Shared Library & WebAssembly

```sh
# Build 871 KB stateful C11 shared library + auto-generated include/bloodytools.h
blood build --emit cdylib --emit-header include/bloodytools.h --opt 3 --lto full -o libbloodytools.so

# Build 525.4 KB raw (211.6 KB gzipped) freestanding WebAssembly module (0 imports)
blood build --emit cdylib --target wasm32-unknown-unknown --opt z --lto full -o bloodytools.wasm

# Run live zero-dependency cross-runtime integration demos
python3 examples/python_ffi_demo.py   # C11 ctypes -> libbloodytools.so (0.252 ms paraphrase plan)
node examples/wasm_edge_demo.mjs      # Pure WebAssembly.instantiate in Node.js
bun examples/wasm_edge_demo.mjs       # Pure WebAssembly.instantiate in Bun (2.69 ms cold plan)
```

Exported stateful ABI v2 symbols declared in [`include/bloodytools.h`](include/bloodytools.h) (generation-tagged `u64` handles via `std.hot` — double-free/UAF safely returns `-6`):
* **Engine lifecycle:** `bt_version()`, `bt_engine_new(config_json)`, `bt_engine_free(handle)`
* **Zero-trust ingestion & skills:** `bt_engine_register_tool_json`, `bt_engine_register_skill_md`, `bt_engine_hydrate_skill_json`
* **Planning, online learning & audit:** `bt_engine_plan_turn_json`, `bt_engine_record_feedback_json`, `bt_engine_export_state_json`, `bt_engine_import_state_json`, `bt_engine_audit_summary_json`
* **Stateless helpers:** `bt_sha256_hex`, `bt_scan_manifest`, `bt_compile_tool_json`, `bt_parse_model_calls`

_For detailed release notes and architecture changes, see [`CHANGELOG.md`](CHANGELOG.md)._

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ROADMAP -->
## Roadmap

- [x] **v0.0.1** — Full zero-dependency native Blood rebuild (all 6 engine layers, linear `OneShotApproval`, `shareable service` parallel scheduler, live MCP `2025-03-26` + UTCP transports, standalone router daemon, federation, C11 `cdylib`, and `wasm32` target)
- [x] **v0.0.2** — SIMD `f32x8` contiguous slabs & zero-rebuild planning (`513 µs` P50 at 2,500 tools, `167.1 µs` median `plan_turn_500`), `93.33%` F1 500-tool paraphrase recall, stateful generation-tagged C11 & 0-import Edge WASM ABI v2 with live Python/Node/Bun demos, concurrent `PoolTasks` router + active background Markov prefetch + `SecureMap` headers, and live Ollama SLM eval harnesses (`eval-live`, `eval-workspace`, `eval-live-paraphrase`)
- [ ] **v0.0.3** — Persistent `pkg/bsqlite` learned-state & hash-chained audit ledger backend + interactive `pkg/tui` live working-set inspector
- [ ] **v0.0.4** — Native TLS (`pkg/http/tls`) upstream federation & HTTP/2 streaming MCP transport

See the [open issues](https://github.com/aswin402/bloodytools/issues) for a full list of proposed features and known issues.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
## Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Run the verification gate (`blood test && blood check && blood lint`)
4. Commit your Changes (`git commit -m 'feat: add AmazingFeature'`)
5. Push to the Branch (`git push origin feature/AmazingFeature`)
6. Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

### Top contributors

<a href="https://github.com/aswin402/bloodytools/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=aswin402/bloodytools" alt="contrib.rocks image" />
</a>

<!-- LICENSE -->
## License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for more information.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
## Contact

**aswin402** — [aswinvishal402@gmail.com](mailto:aswinvishal402@gmail.com)

Project Link: [https://github.com/aswin402/bloodytools](https://github.com/aswin402/bloodytools)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- ACKNOWLEDGMENTS -->
## Acknowledgments

* [tool-lattice](https://github.com/aswin402/tool-lattice) — Original Rust research engine & benchmark suite that inspired this native Blood port
* [Blood Programming Language](https://github.com/anomalyco/blood) — Linear ownership, algebraic effects, and zero-overhead native/C/WASM compilation
* [Model Context Protocol (MCP 2025-03-26)](https://modelcontextprotocol.io/) & [Universal Tool Calling Protocol (UTCP)](https://www.utcp.io/)
* [Best-README-Template](https://github.com/othneildrew/Best-README-Template) — Documentation layout structure

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/aswin402/bloodytools.svg?style=for-the-badge
[contributors-url]: https://github.com/aswin402/bloodytools/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/aswin402/bloodytools.svg?style=for-the-badge
[forks-url]: https://github.com/aswin402/bloodytools/network/members
[stars-shield]: https://img.shields.io/github/stars/aswin402/bloodytools.svg?style=for-the-badge
[stars-url]: https://github.com/aswin402/bloodytools/stargazers
[issues-shield]: https://img.shields.io/github/issues/aswin402/bloodytools.svg?style=for-the-badge
[issues-url]: https://github.com/aswin402/bloodytools/issues
[license-shield]: https://img.shields.io/github/license/aswin402/bloodytools.svg?style=for-the-badge
[license-url]: https://github.com/aswin402/bloodytools/blob/main/LICENSE
[blood-shield]: https://img.shields.io/badge/Blood-v0.0.24-B8231A?style=for-the-badge
[blood-url]: https://github.com/anomalyco/blood
[Blood-badge]: https://img.shields.io/badge/Blood_Lang-0.0.24-B8231A?style=for-the-badge
[MCP-badge]: https://img.shields.io/badge/MCP-2025--03--26-181412?style=for-the-badge
[MCP-url]: https://modelcontextprotocol.io/
[Wasm-badge]: https://img.shields.io/badge/WebAssembly-212_KB_gz-654FF0?style=for-the-badge&logo=webassembly&logoColor=white
[Wasm-url]: https://webassembly.org/
[C11-badge]: https://img.shields.io/badge/C11_ABI-libbloodytools.so-555555?style=for-the-badge&logo=c&logoColor=white
[C11-url]: https://github.com/aswin402/bloodytools/blob/main/include/bloodytools.h
[Otel-badge]: https://img.shields.io/badge/OpenTelemetry-OTLP%2FJSON-F5A800?style=for-the-badge&logo=opentelemetry&logoColor=black
[Otel-url]: https://opentelemetry.io/
