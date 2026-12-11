# Learning roadmap and MVP critical path

## Effort (provisional, before the prerequisite check)

| Priority | Issues | Estimated hours |
|---|---|---|
| P0 — core MVP | 30 | ~190 h |
| P1 — advanced portfolio | 23 | ~147 h |
| P2 — research extensions | 11 | ~67 h |
| **Total backlog** | **64** | **~404 h** |

**What this means:** at ~30 h/week alongside classes and TA work, P0 takes about **6 weeks**, and the whole backlog about **13–14 weeks**. The six-week outline below fits that pace if Weeks 4–6 hold the P0 work that spills over plus selected P1 items. Hitting a "portfolio-ready MVP at the end of Week 3" takes either ~60 h/week or the cut-down 7-day scope further below. Estimates are revised after the issue #02 mastery check and again after Milestone 1.

## Smallest independently useful milestone

**Milestone 1 P0 (issues 01–08):** a tested, from-scratch graph library (representations, BFS, DFS/components, Dijkstra, PageRank) validated against NetworkX. It stands alone as a portfolio item and is the foundation for everything else.

## MVP critical path (longest dependency chain to a portfolio MVP)

```
01 env ─► 11 dataset ─► 12 ingest/chunk ─► 13 entities ─► 14 dedup ─► 15 relations ─► 16 schema ─► 17 KG build
                                   │                                                               │
                                   ├─► 21 BM25                                                     ▼
                                   ├─► 22 embeddings ─► 23 dense ─────────────────────────► 26 hybrid ─► 55 compare ─► 63 report ─► 64 portfolio
                                   └─► 53 eval set ─► 54 metrics ───────────────────────────┘    ▲
 02 terms ─► 03 reps ─► 04 BFS ─► 05 DFS ─┐                                                       │
                     └► 06 Dijkstra ──────┴► 08 validate        24 query matching ─► 25 graph retrieval ─► 28 provenance ─► 57 API ─► 58/59 UI
                     └► 07 PageRank ──────┘
```

The longest chain is 01 → 11 → 12 → 13 → 14 → 15 → 16 → 17 → 25 → 26 → 55 → 63 → 64, about **92 hours** of sequential work. M1 (02–08) runs **in parallel** with it, so you can alternate: algorithms in the morning, pipeline in the afternoon.

## Six-week plan (planning framework, not a guarantee)

| Week | Focus | Issues | Exit check |
|---|---|---|---|
| 1 | Graph fundamentals | 01–08 (+09, 10 if ahead) | M1 interview ≥ 85; all algorithms match NetworkX |
| 2 | Knowledge graph construction | 11–17 | Schema approved; KG built with provenance; stats report |
| 3 | Retrieval | 21–26, 28, 53–54 | Dev/test split frozen; four methods return evidence |
| 4 | Evaluation + API + UI (P0 finish) **then** graph ML starts | 55, 57–59, 63 draft; 30–31 | Central question answered on test split |
| 5 | Graph ML + spectral | 32–37, 39–42 | Measured GCN and link-prediction results |
| 6 | Extensions + delivery | 27, 48–50, 56, 61–62, 64 | Portfolio materials verified against results |

Graphon work (43–47) and audio/video (51–52) come after Week 6 unless you're ahead of schedule.

## Accelerated seven-day MVP (≈ 9–10 h/day; deliberately cut scope)

The goal is a working graph retrieval system, not mastery of every topic. Anything left out here stays in the backlog.

| Day | Do | Cut for now |
|---|---|---|
| 1 | 01, 03 (adjacency list only + converters), 04 BFS | matrix variants beyond conversion, 02 written notes (do orally) |
| 2 | 07 PageRank, 08 (BFS + PageRank comparisons only), 11 on a ~60-article Wikipedia slice | 05, 06 (do after the MVP) |
| 3 | 12 (one chunking strategy), 13 (spaCy NER + noun chunks), 14 (rule-based only) | second chunking strategy, embedding-based dedup |
| 4 | 15 (co-occurrence + PMI only), 16, 17 | dependency-pattern relations |
| 5 | 21, 22, 23, 24 (exact/alias + dense fallback) | FAISS |
| 6 | 25 (1-hop + 2-hop BFS), 26 (RRF only), 28, 53 (20 queries, frozen split), 54 | weighted traversal, weighted-sum fusion |
| 7 | 55 (dev + test run), 57 (`/api/search`, `/api/health` only), README with measured results | UI (58–59), report (63) |

## Teaching method (every concept issue)

Concept → formulation → **you** solve a hand exercise → hints, not answers → you describe the algorithm (inputs, outputs, data structures, edge cases, complexity) → you implement → verify against the hand example, tests and a reference library → a transfer problem → apply it to GraphMind → mastery check (100-point rubric, target ≥ 85, scores logged in `PROGRESS.md`).
