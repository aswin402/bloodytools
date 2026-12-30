<a id="readme-top"></a>

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.jpg">
  <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.jpg">
  <img alt="bloodytools — Zero-Dependency Native Blood Mathematical AI Agent Tool-Lattice Engine" src="./assets/hero-dark.jpg" width="100%">
</picture>

<br /><br />

[![Release][release-shield]][release-url]
[![Tests][tests-shield]][quickstart-url]
[![Blood][blood-shield]][blood-url]
[![Latency][latency-shield]][benchmarks-url]
[![License][license-shield]][license-url]

</div>

---

### Sub-millisecond tool routing, formal precondition gating, and zero-trust execution for AI agents — in zero-dependency native Blood.

> *Dumping 500 MCP schemas burns 112,587 tokens per turn and crashes 1.2B SLMs at 50% completion; flat top-K retrieval breaks prompt KV caches and misses multi-hop prerequisites.*

**bloodytools** is a zero-dependency native **Blood** (`v0.0.24`) rebuild and evolution of [tool-lattice](https://github.com/aswin402/tool-lattice). From 34 pure-Blood modules (`std`-only), it ships a **2.4 MB** native CLI & concurrent MCP `2025-03-26` gateway daemon, an **847 KB** stateful C11 shared library (`libbloodytools.so` + [`include/bloodytools.h`](include/bloodytools.h)), and a **207.3 KB** gzipped (**0-import**) freestanding WebAssembly edge engine (`bloodytools.wasm`).

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>212 us Planning at 2,500 Tools (99.97% Token Savings)</h3>
      <p>Contiguous AVX2/SIMD128 <code>f32x8</code> embedding slabs, O(N) fixed-capacity top-K selection, and dense integer-slot Goldilocks submodular optimization compress 582,237 DumpAll tokens down to <strong>158 tokens/turn</strong> at <strong>212 us P50</strong> (6.79x faster than the Rust baseline) with 100.0% recall, 100.0% precision, and 0.0% trap leakage.</p>
    </td>
    <td width="50%" valign="top">
      <h3>100% Live 1.2B SLM Completion &amp; 18.6x Faster Inference</h3>
      <p>Bounded Horn-clause backward chaining with dynamic Ready-Frontier projection (<code>F*(S*, W)</code>) and Plane-0 SHA-256 KV-cache pinning take a live 1.2B Q4_K_M LFM2.5 SLM from 50.0% completion / 26.5s latency (<code>ManyTools-40</code>) to <strong>100.0% completion / 1.43s latency</strong> across 500 enterprise tools.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Zero-Trust Security Kernel &amp; Compile-Time Linear Safety</h3>
      <p>Blocks <strong>10/10 adversarial attacks</strong> (0/60 false positives): 3-stage <code>MCP-Guard</code>, <code>ETDI</code> SHA-256 rug-pull pinning, product-lattice IFC (<code>$ref_N</code>), frozen monotonic <code>MiniScope</code> policies, OS-CSPRNG <code>std.SecureMap</code> HTTP headers, and Blood-native <code>linear struct OneShotApproval</code> single-use tokens.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Concurrent Gateway, Atomic Ledger &amp; 0-Import Edge WASM</h3>
      <p>Bounded <code>PoolTasks</code> HTTP workers with active background Markov speculative prefetching, crash-safe <code>Fs.write_atomic</code> persistence (<code>--data-dir</code>) with tamper-checked SHA-256 audit chains, interactive ANSI <code>tui</code> inspector, and generation-tagged C11/WASM ABI v2 handles (double-free/UAF safely returns <code>-6</code>).</p>
    </td>
  </tr>
</table>

---

## Quick Start

### Human Quick Start (30 Seconds)

```sh
git clone https://github.com/aswin402/bloodytools.git && cd bloodytools
blood load . && blood test
blood build --opt 3 --lto full -o bloodytools
./bloodytools all
```

Launch the interactive ANSI working-set inspector or concurrent MCP `2025-03-26` + REST router with crash-safe persistence:

```sh
# Interactive working-set & Ready-Frontier inspector (500-tool catalog)
./bloodytools tui 500

# Concurrent MCP 2025-03-26 + 18-route REST daemon with atomic state & audit persistence
./bloodytools serve --bind 127.0.0.1:8787 --catalog 500 --data-dir ./.bloodytools_data
```

> [!TIP]
> Requires the **Blood `v0.0.24`+** toolchain (`blood --version`) and **Clang 16+**. Run `just --list` for preconfigured release, benchmark, C11 `cdylib`, and `wasm32` recipes.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Read [`package.blood`](package.blood), [`justfile`](justfile), and [`include/bloodytools.h`](include/bloodytools.h) before editing. Inner dev loop: `blood test`; final release gate: `blood check && blood lint && blood build --opt 3 --lto full -o bloodytools`.

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Clone https://github.com/aswin402/bloodytools, run `blood load . && blood test && blood check`, build with `just release`, and inspect a 500-tool working set with `./bloodytools tui 500 --once "Refund customer order ORD-4821 for 2500 cents" --no-color`.
```

**Connect as an MCP `2025-03-26` Bridge (4 KV-Stable Meta-Tools):**

```json
{
  "mcpServers": {
    "bloodytools-router": {
      "url": "http://127.0.0.1:8787/mcp"
    },
    "bloodytools-workspace": {
      "command": "./bloodytools",
      "args": ["mcp-serve-stdio", "/path/to/workspace"]
    }
  }
}
```

---

## Visual Benchmark Breakdown

Measured on native Blood `0.0.24` (`blood build --opt 3 --lto full` / `blood bench`) and live local Ollama (`mivi-lfm25-instruct-exact-bench:latest`, 1.2B LFM2.5 Q4_K_M, 500-tool catalog).

### 2,500-Tool Planning Latency (P50, Lower is Better)

```text
bloodytools v0.0.3 (Blood)  ██████                                    212 us (P99: 491 us)
bloodytools v0.0.2 (Blood)  ██████████████                            513 us (P99: 1,853 us)
tool-lattice v0.0.8 (Rust)  ████████████████████████████████████████  1,440 us
bloodytools v0.0.1 (Blood)  █████████████████████████████████████████ 1,629 us
```

### Live 1.2B SLM End-to-End Latency & Accuracy (500 Tools, 8 Stateful Tasks)

```text
ToolLattice-Native (100% done)  ██                                      1,427 ms  (368 tok)
ToolLattice-TSCG   (87.5% done) ██████                                  3,820 ms  (439 tok)
Minimal-3          (12.5% done) ████████████████                       10,458 ms  (1,010 tok)
NaiveTopK-10 BM25  (87.5% done) ██████████████████████████             17,307 ms  (2,226 tok)
ManyTools-40       (50.0% done) ██████████████████████████████████████ 26,486 ms  (7,889 tok, 1 crash)
```

### Live 1.2B SLM Head-to-Head Summary (`mivi-lfm25-instruct-exact-bench:latest`, 500 Tools)

| Regime | Done% | Turn-1% | Trap% | Avg Prompt Tok | Avg Wall Latency | Canon Saves | Crashes |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1. `ManyTools-40` (Too Many) | 50.0% | 37.5% | 0.0% | 7,889 | 26,486 ms | 0 | 1 |
| 2. `Minimal-3` (Too Low) | 12.5% | 12.5% | 12.5% | 1,010 | 10,458 ms | 0 | 0 |
| 3. `NaiveTopK-10` (BM25) | 87.5% | 62.5% | 0.0% | 2,226 | 17,307 ms | 0 | 0 |
| **4. `ToolLattice-Native`** | **100.0%** | **100.0%** | **0.0%** | **368** | **1,427 ms** | **4** | **0** |
| **5. `ToolLattice-TSCG`** | **87.5%** | **87.5%** | **0.0%** | **439** | **3,820 ms** | **3** | **0** |

### Multi-Scale Stress Sweep (`60 -> 2,500` Tools) & Native `blood bench` (`-O3`)

| Catalog Size | Index Build | P50 Select | P99 Select | Avg `\|S\|` | DumpAll Tok | Lattice Tok | Saved |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 60 | 0.85 ms | **109 us** | 223 us | 2.33 | 10,208 | 159 | 98.44% |
| 200 | 2.31 ms | **128 us** | 226 us | 2.33 | 42,541 | 159 | 99.63% |
| 500 | 5.54 ms | **129 us** | 274 us | 2.33 | 112,587 | 159 | 99.86% |
| **2,500** | **29.39 ms** | **212 us** | **491 us** | **2.33** | **582,237** | **158** | **99.97%** |

* **500-Tool Ablation (`ToolLattice-Full`):** **185 us** avg latency (vs Rust `1,604 us` — **8.67x faster**), **100.0%** Recall / Precision / F1 / Prereq / KV-cache, **0.0%** Trap, **100/100/100%** 4K/8K/128K Survival.
* **500-Tool Paraphrase Suite (`eval-embedders`):** `SemanticConcept (256-D)` achieves **93.33% F1** (`92.50%` Recall, `95.00%` Precision, `0.00%` Trap) at **601.64 us** p50 (vs `74.17%` F1 for `SubwordHash 128-D`).
* **Native Microbenchmarks (`blood bench`):** `bench_plan_turn_500` **103.3 us** median (`5.5 MiB` RSS) · `bench_index_build_500` **5.35 ms** · `bench_mcp_guard_scan` **833.4 ns** · `bench_sha256_etdi` **715.8 ns**.
* **Security & Parallelism:** **10/10** adversarial attacks blocked (**100.0% ASR reduction**, `0/60` benign FP) · **1.70x** multi-core read batch speedup.

---

## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    Q["User Query + WorldState"] --> I["Hybrid BM25+ & SIMD f32x8 Slab"]
    I --> L["Lazy Horn-Clause Logic Lattice"]
    L --> G["Dense Integer-Slot Goldilocks Optimizer"]
    G --> W["Ready-Frontier F*(S*, W) + TSCG Wire"]
    W --> S["MCP-Guard + IFC + Linear Approval Kernel"]
    S --> P[("Atomic Ledger & Markov Prefetch Cache")]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| Inverted BM25+ & SIMD `f32x8` Slab | `O(N)` | Contiguous `Vec<f32>` dual-FMA AVX2/SIMD128 scoring with fixed-capacity top-K cutoff (zero full sort, early anti-pattern skip) |
| Lazy Horn-Clause Logic Lattice | `O(M * d)` | Evaluates strictly over top-`M` funnel (`M <= 28`) using precomputed `effect_providers` slot tables (`depth <= 3`) |
| Dense Integer-Slot Goldilocks | `O(K * P^2)` | Flat `sim_matrix`, `clause_scores`, `aspect_scores`, zero-allocation log-sum-exp Shannon entropy, zero inner-loop map/string allocations |
| Zero-Trust Execution & Persistence | `O(1)` | Cached `approved_cache`, OS-keyed `SecureMap` headers, `write_epoch` prefetch invalidation, `Fs.write_atomic` + SHA-256 audit chain |

---

## Configuration & Secrets Contract

> [!CAUTION]
> Never commit real API keys, bearer tokens, or `.env` files to version control. Always freeze `PolicyEngine` rules in `tool-lattice.json` (`"freeze_policy": true`) before exposing `bloodytools serve` beyond localhost, and verify `--data-dir` audit chains on startup.

| Option / Variable | Type | Default | Sensitive | Validation / Notes |
| :--- | :---: | :--- | :---: | :--- |
| `BLOOD_CC` | `path` | system `clang` | No | Clang 16+ C compiler used by `blood build` |
| `BLOOD_DB` | `path` | user cache | No | Optional Blood store directory override |
| `--bind HOST:PORT` | `str` | `127.0.0.1:8787` | No | Loopback or explicit interface address for `bloodytools serve` |
| `--data-dir DIR` | `path` | none (memory) | Yes | Enables crash-safe `Fs.write_atomic` ledger (`state.json`, `approvals.json`, tamper-checked `audit.jsonl`) |
| `--config FILE` | `path` | none | Yes | Declarative `tool-lattice.json` federation manifest (MCP stdio/HTTP, UTCP, `skills_dirs`, frozen `policy_rules`) |
| `--audit-log FILE` | `path` | none | Yes | Optional standalone tamper-evident SHA-256 JSONL audit sink |
| `otlp_endpoint` (config) | `url` | none | Yes | Optional HTTP OTLP/JSON trace export destination |

---

## Deep-Dive Accordion

<details>
<summary><strong>CLI Commands &amp; Live Evaluation Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `./bloodytools all` | Run 500-tool progressive ablation, `60 -> 2,500` scale sweep, and 10-attack security benchmark |
| `./bloodytools tui [N] [--once QUERY] [--no-color]` | Interactive ANSI terminal working-set & Ready-Frontier inspector (`:world`, `:budget`, `:embedder`) |
| `./bloodytools serve [--bind] [--catalog] [--data-dir] [--config]` | Start concurrent `PoolTasks` MCP `2025-03-26` + 18-route REST router with background Markov prefetch |
| `./bloodytools eval-all` | Run all 11 reproducible offline & TCP loopback subsystem evaluation suites |
| `./bloodytools eval-live [MODEL] [HOST] [all\|lattice]` | Run live Ollama SLM head-to-head benchmark across 5 regimes on 500 tools |
| `./bloodytools eval-workspace [MODEL] [HOST]` | Live Ollama SLM + real OS filesystem + MCPTox quarantine + frozen `.env` policy verification |
| `./bloodytools eval-live-paraphrase [MODEL] [HOST]` | Live Ollama SLM 6-task zero-lexical-overlap human paraphrase evaluation |
| `./bloodytools mcp-serve-stdio <WS> [--rug-pull-after=N]` | Built-in local MCP `stdio` workspace server with optional rug-pull drift simulation |
| `blood bench` | Run native statistical microbenchmarks (`-O3`) with median, p95, and peak RSS |

</details>

<details>
<summary><strong>Three Native Targets: CLI, C11 Shared Library &amp; 0-Import Edge WASM</strong></summary>
<br />

```sh
# 1. Native CLI & concurrent router daemon (2.4 MB)
blood build --opt 3 --lto full -o bloodytools

# 2. Stateful C11 shared library (847 KB) + auto-generated include/bloodytools.h
blood build --emit cdylib --emit-header include/bloodytools.h --opt 3 --lto full -o libbloodytools.so

# 3. Freestanding Edge WebAssembly module (510.8 KB raw / 207.3 KB gzipped, 0 imports)
blood build --emit cdylib --target wasm32-unknown-unknown --opt z --lto full -o bloodytools.wasm

# Live zero-dependency cross-runtime integration demos
python3 examples/python_ffi_demo.py   # C11 ctypes -> 0.240 ms paraphrase plan, double-free/UAF = -6
node examples/wasm_edge_demo.mjs      # Pure WebAssembly.instantiate in Node.js (0 npm deps)
bun examples/wasm_edge_demo.mjs       # Pure WebAssembly.instantiate in Bun (3.71 ms cold plan)
```

Exported stateful ABI v2 symbols in [`include/bloodytools.h`](include/bloodytools.h) (generation-tagged `u64` handles via `std.hot`):
* **Lifecycle:** `bt_version`, `bt_engine_new`, `bt_engine_free`
* **Zero-Trust Ingestion & Skills:** `bt_engine_register_tool_json`, `bt_engine_register_skill_md`, `bt_engine_hydrate_skill_json`
* **Planning, Online Learning & Audit:** `bt_engine_plan_turn_json`, `bt_engine_record_feedback_json`, `bt_engine_export_state_json`, `bt_engine_import_state_json`, `bt_engine_audit_summary_json`
* **Pure Stateless Helpers:** `bt_sha256_hex`, `bt_scan_manifest`, `bt_compile_tool_json`, `bt_parse_model_calls`

</details>

<details>
<summary><strong>Architecture &amp; 34 Zero-Dependency Blood Modules</strong></summary>
<br />

| Layer | Modules | Responsibilities |
| :--- | :--- | :--- |
| **Layer 0 — Foundation** | `error`, `crypto`, `types`, `json_parse` | Pure-Blood FIPS 180-4 SHA-256, FNV-1a, canonical RFC 8259 JSON, strict & SLM-lenient JSON parsers, IFC product lattice |
| **Layer 1 & 2 — Registry & Retrieval** | `registry`, `index`, `graph`, `online_learning` | ETDI SHA-256 pinning, rug-pull quarantine, inverted BM25+ + SIMD `f32x8` TDWA slabs, O(N) top-K, anti-pattern negation, Markov priors, circuit breaker, EMA aligner |
| **Layer 3 & 4 — Planning & Wire** | `logic`, `goldilocks`, `compiler`, `wire` | Precomputed Horn-clause backward chaining, `MiniScope`, dense integer-slot Goldilocks, TSCG compiler, Opaque Locked-Step Banner, Polyglot Parser, Plane-0 KV wire |
| **Layer 5 — Security & Persistence** | `security`, `approval`, `audit`, `storage`, `prefetch`, `telemetry` | 3-stage `MCP-Guard`, product-lattice IFC (`$ref_N`), frozen `PolicyEngine`, `linear OneShotApproval`, SHA-256 audit log, atomic disk ledger, speculative prefetch, OTLP traces |
| **Layer 6 — Runtime & Agents** | `scheduler`, `harness`, `skills`, `delegation`, `codemode` | `shareable service` parallel scheduler, cached `ToolLattice` facade, L0-L1-L2 `SKILL.md` disclosure, role-scoped delegation, sandboxed `lattice.exec` VM |
| **Transports, Gateway, ABI & UI** | `http_client`, `mcp`, `utcp`, `server`, `federation`, `abi_exports`, `tui`, `bench`, `evals`, `live_eval`, `main` | HTTP/1.1 + SSE, MCP `2025-03-26`, proxy-free UTCP, concurrent `PoolTasks` router + active background prefetch + `SecureMap` headers, federation, ABI v2, ANSI `tui`, evals & CLI |

</details>

<details>
<summary><strong>Roadmap, Contributing &amp; License</strong></summary>
<br />

- [x] **v0.0.1** — Complete zero-dependency native Blood rebuild (all 6 layers, linear `OneShotApproval`, `shareable service` scheduler, MCP `2025-03-26`, UTCP, federation, C11 + WASM32)
- [x] **v0.0.2** — SIMD `f32x8` slabs, 500-tool paraphrase suite (`93.33%` F1), zero-rebuild planning, `SecureMap` headers, stateful generation-tagged ABI v2, concurrent `PoolTasks` router + active background Markov prefetch, live Ollama eval harnesses
- [x] **v0.0.3** — Dense integer-slot Goldilocks + O(N) top-K (`212 us` P50 @ 2,500 tools, `103.3 us` `plan_turn_500`), zero-clone `approved_cache`, crash-safe `Fs.write_atomic` persistence ledger (`--data-dir`), interactive ANSI `tui` inspector, live 1.2B LFM2.5 SLM head-to-head benchmarks (`100.0%` completion, `18.6x` faster inference)
- [ ] **v0.0.4** — Native TLS (`pkg/http/tls`) upstream federation, HTTP/2 streaming MCP transport, and PGO (`--pgo`) release pipeline

**Contributing:** Fork the repo, create a branch (`feat/your-change`), run `blood test && blood check && blood lint`, and open a Pull Request. Distributed under the **MIT License** ([`LICENSE`](LICENSE)). See [`CHANGELOG.md`](CHANGELOG.md) for full release history.

</details>

---

<div align="center">

[![Blood Lang][stack-blood]][blood-url]
[![MCP 2025-03-26][stack-mcp]][mcp-url]
[![WebAssembly][stack-wasm]][wasm-url]
[![C11 ABI][stack-c11]][c11-url]
[![OpenTelemetry][stack-otel]][otel-url]

<br />

<sub>Built with Kurohi craftsmanship by <a href="https://github.com/aswin402">aswin402</a> &middot; Distributed under the <strong>MIT License</strong> &middot; <a href="#readme-top">Back to top ↑</a></sub>

<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/footer-kurohi-sumie-waves-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="./assets/footer-kurohi-sumie-waves-light.png">
  <img alt="Kurohi Sumi-e Ink & Watercolor Waves Footer" src="./assets/footer-kurohi-sumie-waves-dark.png" width="100%">
</picture>

</div>

<!-- MARKDOWN LINKS & IMAGES -->
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.3-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: https://github.com/aswin402/bloodytools/releases
[tests-shield]: https://img.shields.io/badge/TESTS-44%2F44_PASS-5ee6b0?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[blood-shield]: https://img.shields.io/badge/BLOOD-v0.0.24-ff8c42?style=for-the-badge&labelColor=0d090a
[blood-url]: https://github.com/anomalyco/blood
[latency-shield]: https://img.shields.io/badge/2.5K_TOOLS-212_us_P50-ffd07b?style=for-the-badge&labelColor=0d090a
[benchmarks-url]: #visual-benchmark-breakdown
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
[stack-blood]: https://img.shields.io/badge/Blood_Lang-0.0.24-0d090a?style=for-the-badge&labelColor=0d090a&color=ff2414
[stack-mcp]: https://img.shields.io/badge/MCP-2025--03--26-0d090a?style=for-the-badge&labelColor=0d090a&color=ff8c42
[mcp-url]: https://modelcontextprotocol.io/
[stack-wasm]: https://img.shields.io/badge/WASM32-207_KB_gz_(0_imports)-0d090a?style=for-the-badge&logo=webassembly&logoColor=c482ff&labelColor=0d090a&color=c482ff
[wasm-url]: https://webassembly.org/
[stack-c11]: https://img.shields.io/badge/C11_ABI-libbloodytools.so-0d090a?style=for-the-badge&logo=c&logoColor=78dcff&labelColor=0d090a&color=78dcff
[c11-url]: ./include/bloodytools.h
[stack-otel]: https://img.shields.io/badge/OpenTelemetry-OTLP%2FJSON-0d090a?style=for-the-badge&logo=opentelemetry&logoColor=ffd07b&labelColor=0d090a&color=ffd07b
[otel-url]: https://opentelemetry.io/
