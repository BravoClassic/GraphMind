# Architecture (v0.1 — planning)

This document describes the target shape. Modules are created **when an issue needs them**, not in advance; the scaffold only contains the P0 packages.

## Data flow (P0)

```
 raw docs (txt/md/pdf)
        │  ingestion/        load → extract → normalize → chunk (ids + source spans)
        ▼
 chunks.jsonl ───────────────┬───────────────────────────────┐
        │  extraction/       │ embeddings/                   │ retrieval/lexical (BM25)
        ▼                    ▼                               │
 entities + relations   chunk vectors (L2-normalised)        │
        │  graphs/construction/                              │
        ▼                                                    │
 typed KG (NetworkX MultiDiGraph, provenance on every edge)  │
        │  graphs/algorithms/  (BFS, DFS, Dijkstra, PageRank, PPR — Gerald's own)
        ▼                                                    ▼
 retrieval/  graph expansion · PPR · hybrid (score fusion / RRF) ◄── dense top-k
        │
        ▼
 ranked evidence + sources + paths + latency ──► api/ (FastAPI) ──► frontend (later)
        │
        ▼
 evaluation/  Recall@k, MRR, nDCG, latency on a frozen dev/test query set
```

## Package map

| Package | Created by issue | Responsibility |
|---|---|---|
| `graphs/representations` | 03 | Edge list, adjacency list, adjacency matrix, conversions |
| `graphs/algorithms` | 04–10 | BFS, DFS/components, Dijkstra, PageRank, PPR, centrality |
| `ingestion` | 12 | Loaders, normalisation, chunking strategies |
| `extraction` | 13–15 | NER, concept extraction, normalisation, relation extraction |
| `graphs/construction` | 16–17, 20 | Schema, KG build, dedup, incremental updates |
| `embeddings` | 22 | Sentence-Transformer wrapper, cosine similarity |
| `retrieval` | 21, 23–28 | Lexical, dense, graph, hybrid, provenance |
| `evaluation` | 53–56 | Query set loader, metrics, comparison harness |
| `api` | 57 | FastAPI app and schemas |
| `graphs/storage` | 18 (P1) | Neo4j persistence — **not scaffolded yet** |
| `graph_ml` | 30–38 (P1) | Features, random walks, link prediction, GNNs — **not scaffolded yet** |
| `graphons` | 39–47 (P1/P2) | Spectral, ER/SBM, graphon sampling/estimation — **not scaffolded yet** |
| `multimodal` | 48–52 (P1/P2) | CLIP images, transcripts, video segments — **not scaffolded yet** |
| `frontend/` | 58–60 | Next.js + Cytoscape.js — **not scaffolded yet** |

## Key design decisions (see `decisions/`)

- **In-memory first.** NetworkX until the construction logic is correct; Neo4j only when persistence or multi-hop Cypher solves a concrete problem (issue 18).
- **Exact cosine before ANN.** With ≤ ~50k chunks, a NumPy matrix product is exact and fast enough; FAISS is an optional comparison.
- **Transparent fusion before learned fusion.** Normalised weighted sum and RRF, tuned on dev only.
- **Provenance is a first-class field**, not a log line: `(doc_id, chunk_id, char_start, char_end, method, confidence)` on every derived node/edge.

## Open questions for Gerald (decide in the linked issues)

- Directed vs undirected entity–entity edges (16)
- Similarity → cost transform for Dijkstra on semantic edges (06, 25)
- Sparsification rule: top-k vs threshold vs both (17)
