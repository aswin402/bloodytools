# Changelog

All notable changes to **bloodytools** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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
