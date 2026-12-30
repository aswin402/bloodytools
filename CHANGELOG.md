# Changelog

All notable changes to **bloodytools** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.0.3] - 2026-12-31

Dense integer-slot hot-path optimization (**6.79x faster than Rust at 2,500 tools**), crash-safe atomic disk persistence (`--data-dir`), interactive ANSI terminal inspector (`bloodytools tui`), verified live 1.2B SLM head-to-head benchmarks (**100.0% completion, 18.6x faster end-to-end inference**), and Kurohi Master documentation redesign.

### ⚡ Performance

- **Dense Integer-Slot Goldilocks Optimizer & O(N) Top-K Retrieval (`src/goldilocks.blood`, `src/index.blood`, `src/harness.blood`):**
  - Replaced inner-loop string-keyed `Map<str, ...>` caches (`sim_cache`, `clause_maps`, `aspect_cov_cache`) with dense `0..pool_n` flat matrices (`sim_matrix`, `clause_scores`, `aspect_scores`) and zero-allocation two-pass log-sum-exp `shannon_decision_entropy_indexed`.
  - Replaced full `O(N log N)` sorting in `HybridToolIndex.score_top_candidates` with an `O(N)` fixed-capacity top-K buffer with early anti-pattern cutoff, precomputed `IndexedTool.action_verb`, and AVX2 `f32x8` `tool_similarity_slots`.
  - Added zero-clone `approved_cache` inside `ToolLattice.plan_turn` so unfiltered / `approved_only()` turns never deep-clone the full tool catalog.
- **Measured `--opt 3 --lto full` Benchmarks:**
  - **Scale `N=2,500`:** `513 us` → **`212 us` P50** (**7.68x** faster than `v0.0.1`, **6.79x** faster than Rust's `1,440 us`); **P99:** `1,853 us` → **`491 us`** (**14.81x** faster than `v0.0.1`).
  - **Scale `N=500`:** `244 us` → **`129 us` P50** (`274 us` P99); **500-tool ablation:** `332 us` → **`185 us`** avg (**8.67x** faster than Rust's `1,604 us`).
  - **`blood bench` `bench_plan_turn_500`:** `167.1 us` → **`103.3 us` median** (`107.6 us` p95, `5.5 MiB` peak RSS).

### 🚀 Added

- **Crash-Safe Atomic Disk Persistence Ledger (`src/storage.blood`, `src/approval.blood`, `src/server.blood`, `src/main.blood`):**
  - Built directly on Blood `std.sys.Fs.write_atomic` (`O_EXCL` temp file + atomic rename) with zero external dependencies.
  - Persists `state.json` (online aligner, Markov graph, `WorldState` predicates, router counters), `approvals.json` (cryptographic single-use `ApprovalStore` token hashes), and `audit.jsonl` (tamper-evident SHA-256 hash chain verified fail-closed on reload).
  - Added `--data-dir DIR` CLI option to `bloodytools serve`, automatic persistence on mutating routes, `POST /v1/state/flush`, and `"persisted"` / `"data_dir"` fields in `GET /health`.
- **Interactive ANSI Terminal Inspector (`src/tui.blood`, `src/main.blood`):**
  - Added `bloodytools tui [N] [--once QUERY] [--no-color]` showing live working sets, `READY` / `LOCKED` / `DONE` frontiers, token compression bars, TSCG wire projections, and interactive `:world +pred/-pred`, `:budget 4k|8k|128k`, `:embedder subword|concept` controls.
- **Verified Live 1.2B SLM Head-to-Head Benchmarks (`mivi-lfm25-instruct-exact-bench:latest`, 500 Tools, 8 Stateful Tasks):**
  - `ToolLattice-Native`: **100.0%** completion, **100.0%** Turn-1 valid, **0.0%** traps, **368** avg prompt tokens, **1,427 ms** avg wall latency (**18.6x faster** than `ManyTools-40` at `50.0%` / `26,486 ms`, and **12.1x faster** than `NaiveTopK-10` at `87.5%` / `17,307 ms`).
  - `eval-workspace`: verified live MCPTox quarantine, `1/200` tool selection (`87` compact tokens), live SLM `fs.read_file` execution, and frozen `.env` policy block.
- **Kurohi Master README & Adaptive Assets (`README.md`, `assets/hero-dark.jpg`, `assets/hero-light.jpg`):**
  - Upgraded `README.md` to Kurohi Master style with dark/light `1280x488` Japanese Neo-Traditional Ink & Watercolor panoramic hero banners and adaptive Sumi-e wave footers.

## [0.0.2] - 2026-12-30

Major performance, concurrency, security, ABI, and live-evaluation release — pushing native Blood planning latency **3.18× faster at 2,500 tools** (**2.81× faster than the original Rust implementation**), adding stateful generation-tagged C11 & freestanding Edge WASM engine handles, a concurrent multi-client router with active background Markov speculative prefetching, and live local Ollama SLM evaluation harnesses.

### ⚡ Performance & Hot-Path Engineering

- **AVX2 / WASM SIMD128 `f32x8` Contiguous Embedding Slab (`src/index.blood`, `src/online_learning.blood`):**
  - Replaced scattered per-tool heap vector walks with a contiguous `embedding_slab: Vec<f32>` scored via dual-FMA `std.simd.f32x8` / `std.simd.f64x4` lanes and zero-string-clone 24-byte `@derive(Copy) SlotScore` ranking.
  - Switched posting-list and Horn-clause provider indexing to in-place `Map.push_entry`.
- **Zero-Rebuild Per-Turn Planning (`src/goldilocks.blood`, `src/logic.blood`, `src/index.blood`):**
  - Precomputed `effect_providers: Map<str, Vec<u64>>` and `skill_slots: Vec<u64>` at index build time so `GoldilocksOptimizer` and `LogicEngine.evaluate_targets_indexed` skip O(N) map rebuilds and skill scans per turn.
  - Removed `@derive(Copy)` from large 120B/128B optimizer structs (`GoldilocksConfig`, `GoldilocksOptimizer`).
- **Measured `--opt 3 --lto full` Speedups:**
  - **N=2,500 scale P50:** `1,629 µs` → **`513 µs`** (**3.18× faster** than `v0.0.1`, **2.81× faster** than Rust's `1,440 µs`); **P99:** `7,270 µs` → **`1,853 µs`** (**3.92× faster**).
  - **N=500 scale P50:** `477 µs` → **`244 µs`**; **`blood bench` `bench_plan_turn_500`:** `333.1 µs` → **`167.1 µs` median** (`170.5 µs` p95, `5.6 MiB` peak RSS).
  - **500-tool ablation average latency:** `532 µs` → **`332 µs`** (maintaining **100.0% F1 / Recall / Precision / Prereq / KV-cache**, **0.0% trap**, **159 tok/turn**).
  - **500-tool index build:** `7.34 ms` → **`5.35 ms`** median (`5.7 MiB` RSS); `MCP-Guard`: **`833.4 ns`**; `ETDI SHA-256`: **`715.8 ns`**.

### 🚀 Added

- **Stateful Generation-Tagged C11 & Freestanding Edge WASM ABI v2 (`src/abi_exports.blood`, `include/bloodytools.h`):**
  - Backed by Blood's cross-thread, type-checked, generation-tagged `std.hot` handle table (zero `unsafe` code; double-free and use-after-free safely return `-6` with zero UB).
  - 15 exported `@export("bt_*")` symbols: `bt_version` (`2`), `bt_engine_new`, `bt_engine_free`, `bt_engine_register_tool_json`, `bt_engine_register_skill_md`, `bt_engine_hydrate_skill_json`, `bt_engine_plan_turn_json`, `bt_engine_record_feedback_json`, `bt_engine_export_state_json`, `bt_engine_import_state_json`, `bt_engine_audit_summary_json`, `bt_sha256_hex`, `bt_scan_manifest`, `bt_compile_tool_json`, and `bt_parse_model_calls`.
  - Freestanding `bloodytools.wasm` compiles with **0 external imports** (`525.4 KB` raw / **`211.6 KB` gzipped** with `--opt z --lto full`).
  - Added live zero-dependency integration demos verified across Python 3 (`examples/python_ffi_demo.py`, **`0.252 ms`** paraphrase plan), Node.js, and Bun (`examples/wasm_edge_demo.mjs`, **`2.69 ms`** cold WASM plan in Bun).
- **Concurrent Multi-Client Router Daemon & Active Background Markov Prefetch (`src/server.blood`):**
  - Upgraded `bloodytools serve` to a bounded `PoolTasks` worker pool (`Shared<Mutex<RouterState>>` + `Channel<std.os.Fd>`) with socket read/write outside the mutex lock.
  - Wired 2 dedicated background Markov speculative prefetch workers (`Channel<PrefetchJob>`) enforcing grounded-parameter projection, the 6-point safety gate, and O(1) `write_epoch` coherence invalidation (`prefetch_hit: true` verified over live multi-client loopback TCP).
- **Full 500-Tool Paraphrase Recall Suite (`src/index.blood`, `src/evals.blood`):**
  - Enriched orthogonal concept clusters in `SemanticConcept (256-D)` and upgraded `eval-embedders` to the full 500-tool 18-core + 10-paraphrase head-to-head: **`93.33%` paraphrase F1** (`92.50%` Recall, `95.00%` Precision, `0.00%` Trap) at **`601.64 µs` p50** (vs `74.17%` F1 for `SubwordHash 128-D`).
- **Live Local Ollama SLM Evaluation Harnesses (`src/live_eval.blood`, `src/main.blood`):**
  - Added pure-Blood `/api/chat` client (`ollama_chat`) with Polyglot fallback parsing plus 3 live evaluation commands: `eval-live [MODEL] [HOST] [all|lattice]`, `eval-workspace [MODEL] [HOST]`, and `eval-live-paraphrase [MODEL] [HOST]`.

### 🛡️ Security & Code Quality

- **HashDoS-Hardened HTTP Header Parsing (`src/server.blood`):** Upgraded `ParsedHttpRequest.headers` to OS-CSPRNG-keyed `std.SecureMap<str, str>` (SipHash-1-3).
- **Lint & Verification Polish:** Resolved all `sleep_in_test`, `manual_for_else`, `needless_clone`, `unmarked_copy`, `large_copy_struct`, `unused_fails`, and `unused_needs` lint findings (**42/42 tests passing**, `blood check` ok, `blood lint` exit code `0` with 0 errors and 0 warnings).

## [0.0.1] - 2026-12-30

Initial release — complete, zero-dependency native **Blood (`v0.0.24`)** rebuild of the mathematical AI agent tool-lattice engine, zero-trust security kernel, progressive skill disclosure system, standalone MCP/UTCP gateway daemon, C11 shared library, and WebAssembly runtime.

### ✨ Highlights & Architecture

- **Zero-Dependency Native Blood Engine (`31` modules, `std`-only):**
  - Compiles to a **2.1 MB** native CLI + router binary (`bloodytools`), a **739 KB** C11 shared library with auto-generated header (`libbloodytools.so` + `include/bloodytools.h`), and a **474 KB** standalone WebAssembly module (`bloodytools.wasm`, `wasm32-unknown-unknown`).
  - Achieves **100.0% recall**, **100.0% precision**, **100.0% F1**, **100.0% prerequisite completeness**, **0.0% trap leakage**, **100% SLM-4K / SLM-8K / LLM-128K survival**, **100.0% KV-cache hit rate**, and **99.86% token savings** at 500 tools (**99.97%** at 2,500 tools).

### 🚀 Added

#### Layer 0–2: Deterministic Cryptography, Registry, Hybrid Retrieval & Online Learning
- **Pure-Blood Cryptographic Primitives (`src/crypto.blood`, `src/types.blood`, `src/json_parse.blood`):** Deterministic FIPS 180-4 SHA-256 (`@overflow(wrap)`), 64-bit FNV-1a feature hashing, canonical sorted-key RFC 8259 JSON serialization, and both strict and lenient SLM-resilient JSON parsers.
- **ETDI Tool Registry (`src/registry.blood`):** Deterministic `OrderedMap` registry with canonical SHA-256 manifest pinning, live rug-pull drift quarantine, `Deny > Allow` filtering, and offline sibling-collision auditing.
- **Hybrid BM25+ & Vector Retrieval (`src/index.blood`):** Multi-field inverted-posting BM25+ with ScaleMCP TDWA, Confidence-Scaled Adaptive Hybrid Fusion, Distinguishing-Negation anti-pattern penalties, clause splitting, and zero-vtable pluggable embedders (`128-D SubwordHash`, `256-D SemanticConcept` with 20 orthogonal domain concept clusters, plus live Ollama `/api/embed`).
- **Markov Transition Graph & Circuit Breaker (`src/graph.blood`):** Adjacency-map (`Map<str, Map<str, f64>>`) O(out-degree) Markov transition priors paired with a Beta-Bernoulli health circuit breaker.
- **Online Metric Alignment (`src/online_learning.blood`):** Dynamic-dimension EMA tool centroids, triplet-margin diagonal metric learning, OOV-IDF alias discovery, hard-negative suppression, and full JSON snapshot persistence.

#### Layer 3–4: Logic Lattice, Goldilocks Planner, Compact Compiler & KV-Stable Wire
- **Bounded Horn-Clause Logic Lattice (`src/logic.blood`):** Cycle-safe backward chaining (`depth <= 3`) for multi-hop prerequisites and hierarchical `MiniScope` capability matching.
- **Goldilocks Submodular Optimizer (`src/goldilocks.blood`):** 78/22 Clause + Aspect Facility Location, Jevons-invariant cardinality penalty, Playbook Prerequisite Dominance, Loaded-Skill Idempotence (`0.15x`), and Ready-Frontier splitting.
- **TSCG Schema Compiler & Universal Polyglot Parser (`src/compiler.blood`):** Compact wire schema rendering, Opaque Locked-Step Banner (preventing premature SLM calls to locked goals), JSON/Pythonic/hybrid model tool-call parser, unambiguous ID resolution, and safety-stratified argument canonicalization.
- **Two-Plane KV-Cache Wire (`src/wire.blood`):** Plane-0 SHA-256 system/bridge prefix pinning with lossless append-only session compaction and intra-turn reasoning retention.

#### Layer 5: Zero-Trust Security Kernel, Linear Approvals, Audit, Prefetch & Telemetry
- **3-Stage MCP-Guard & Product-Lattice IFC (`src/security.blood`):** Detects XML/prompt injection, invisible BiDi/zero-width Unicode smuggling, and cross-server namespace shadowing; enforces `(Confidentiality, Integrity)` information-flow control with opaque `$ref_N` handles and monotonic frozen `PolicyEngine` rules (`Deny > Ask > Allow`).
- **Cryptographic Approvals with Blood `linear struct OneShotApproval` (`src/approval.blood`):** Argument-pinned `sha256(tool_id | canonical_args)` approvals plus compile-time linear single-use approval tokens that statically prevent cloning, replay, or forgotten disposal.
- **Hash-Chained Audit Log (`src/audit.blood`):** Tamper-evident SHA-256 hash-chained audit ledger covering 13 event types with JSONL export, verification, and optional disk flushing.
- **Speculative Read-Only Prefetch Cache (`src/prefetch.blood`):** 6-point safety gate, Markov successor prediction, TTL expiration, and O(1) `write_epoch` coherence invalidation on mutations.
- **Zero-Dependency OTLP Telemetry (`src/telemetry.blood`):** Standards-compliant OpenTelemetry proto3-JSON (`resourceSpans[].scopeSpans[].spans[]`) collector and HTTP exporter.

#### Layer 6: Parallel Scheduler, Progressive Skills, Delegation & Code-Mode VM
- **Lock-Partitioned Parallel Scheduler (`src/scheduler.blood`):** Idiomatic Blood `shareable service ToolDispatcher` running contiguous concurrency-safe read batches across cores via `std.tasks.par_map` (`PoolTasks`) while strictly serializing mutating calls (**1.71x** measured multi-core speedup).
- **Progressive `SKILL.md` Playbooks (`src/skills.blood`):** YAML frontmatter + `## Section` parser with `MCP-Guard` + ETDI tamper pinning and on-demand L0→L1→L2 section hydration gated by Horn predicates.
- **Role-Scoped Multi-Agent Delegation (`src/delegation.blood`):** Monotonic `MiniScope` sub-harnesses, `$child_` cross-agent taint conservation, and integrity-gated learning merge-back.
- **Sandboxed `lattice.exec` Code-Mode VM (`src/codemode.blood`):** Compiles concise DSL and JSON DAG pipelines with `par` blocks, `$var.field[i]` projection, hard step/byte/wall-ms limits, and formal IFC taint propagation (**96.34%** intermediate token savings).

#### Live Transports, Gateway Daemon, Federation, C/WASM ABI & Benchmarks
- **Native Transports (`src/http_client.blood`, `src/mcp.blood`, `src/utcp.blood`):** Pure-Blood `std.sys.Net` HTTP/1.1 client (chunked + SSE + RFC 3986 percent-encoding), live MCP `2025-03-26` `stdio` (linear `std.sys.IoChild` for zero leaked zombies) and Streamable HTTP clients, local `mcp-serve-stdio` workspace server, and proxy-free UTCP HTTP/CLI executor.
- **Standalone Router Daemon & Multi-Backend Federation (`src/server.blood`, `src/federation.blood`):** Single-binary `bloodytools serve` exposing both the 4-tool KV-stable MCP bridge (`POST /mcp`) and 17 REST control-plane endpoints, plus declarative `tool-lattice.json` multi-backend federation with live `/v1/federation/resync`.
- **C11 & WebAssembly ABI (`src/abi_exports.blood`, `include/bloodytools.h`):** 6 zero-copy buffer-passing `@export("bt_*")` entrypoints (`bt_version`, `bt_sha256_hex`, `bt_scan_manifest`, `bt_compile_tool_json`, `bt_parse_model_calls`, `bt_plan_catalog_json`).
- **Benchmarks, Evals & CLI (`src/bench.blood`, `src/evals.blood`, `src/main.blood`):** Full 7-variant ablation, 60→2,500 scaling sweep, 10-attack security suite, 4 native `blood bench` microbenchmarks (`333.1 µs` median 500-tool plan, `938 ns` MCP-Guard scan, `940 ns` SHA-256 pin), 11 reproducible `eval-*` suites, and interactive `demo` mode.

### ✅ Verification

- `blood test`: **40/40** unit, security, ablation, ABI, and live TCP loopback tests passing.
- `blood check` & `blood lint`: **0 errors, 0 warnings**.
- Security benchmark: **10/10** adversarial attacks blocked (**100.0% ASR reduction**), **0/60** benign catalog false positives.
