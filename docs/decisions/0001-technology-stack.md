# ADR-0001: Technology stack

**Status:** Proposed — Gerald to accept or amend in issue 01 · **Date:** 2026-12-10

Versions are the latest on PyPI on 2026-12-10. A dry-run resolve of the full Python set succeeded (all packages require Python ≥ 3.10–3.11). **Pin Python 3.12** on the Mac: it has the widest wheel coverage for torch, spaCy, FAISS and gensim on Apple Silicon.

| Need | Choice (version) | Why | Alternatives / trade-off | Introduced in |
|---|---|---|---|---|
| Arrays | NumPy 2.5 | PageRank, GCN maths by hand | — | 01 |
| Sparse / eig | SciPy 1.18 | `scipy.sparse`, `eigsh` for Laplacians | — | 07, 39 |
| Reference graph lib | NetworkX 3.7 | Ground truth to test your algorithms; KG container | igraph / graph-tool (faster, C-backed, less pedagogical) | 08 |
| Tests | pytest 9.2 | — | — | 01 |
| Lexical baseline | rank-bm25 0.2 *or* your own BM25 | tiny, readable | Pyserini (Java, heavier) | 21 |
| NLP | spaCy 3.8 + `en_core_web_sm` | local NER, noun chunks, dependency parses | stanza (slower), GLiNER (zero-shot, heavier) | 13 |
| Text embeddings | sentence-transformers 6.3 + `all-MiniLM-L6-v2` (384-d) | runs on CPU/MPS in seconds for ~10k chunks | `bge-small-en-v1.5`; larger models cost latency | 22 |
| ANN (optional) | faiss-cpu 1.16 | compare exact vs approximate | hnswlib, plain NumPy | 23 |
| PDF | PyMuPDF 2.2 | fast text + span offsets | pypdf (pure Python, weaker layout) — **note AGPL licence; fine for a public portfolio repo** | 12 |
| API | FastAPI 0.167 | typed schemas, OpenAPI docs | Flask | 57 |
| Graph DB (P1) | Neo4j 5 Community (Docker) + `neo4j` driver 6.4 | Cypher, variable-length paths, PROFILE | Memgraph, Kùzu (embedded) | 18 |
| Deep learning (P1) | PyTorch 2.15 (MPS on Apple Silicon) | — | — | 35 |
| GNNs (P1) | PyTorch Geometric 2.8 (core only — no `torch-scatter`/`pyg-lib` needed) | Planetoid/Cora, `GCNConv`, `RandomLinkSplit` | DGL | 36 |
| Node embeddings (P1) | your random-walk sampler + gensim 4.4 Word2Vec | you write the walks, gensim does skip-gram | PyG `Node2Vec` | 31–32 |
| Images (P1) | open_clip or sentence-transformers `clip-ViT-B-32` | shared text–image space | — | 48 |
| Audio (P2) | faster-whisper / whisper.cpp (`base` or `small`) | local, timestamps | — | 51 |
| Frontend | Next.js + TypeScript + Cytoscape.js + Tailwind | reuses BidLive/OverYonder skills | Sigma.js for >10k nodes | 58 |

## Hardware assumptions

Any Apple-Silicon Mac with ≥ 16 GB RAM handles the P0/P1 scope (≤ 200 docs, ≤ 50k chunks, Cora-sized GNNs). Neo4j in Docker needs ~2 GB. Video (52) is the only part that may need care; keep it to a few short clips.

## Verify on your Mac in issue 01

`python3.12 --version`, `docker --version`, `gh --version`, `sysctl -n machdep.cpu.brand_string`, `sysctl -n hw.memsize`, `python -c "import torch; print(torch.backends.mps.is_available())"` (once torch is installed in P1).
