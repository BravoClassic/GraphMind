# GraphMind

**Graph-based multimodal memory and intelligent retrieval engine.** This is a learning and research project.

GraphMind asks whether explicitly modelling relationships as a graph improves retrieval for questions whose answers span several sources. It builds the graph algorithms from scratch, constructs a knowledge graph with provenance from public documents, and compares lexical, dense, graph and hybrid retrieval on a held-out query set.

> Status: **planning / scaffold**. No results yet. Every number that appears here later will be measured and reproducible.
>
> GraphMind is an independent study of published methods (knowledge graphs, Personalized PageRank, graph ML, stochastic block models, graphons). It does not reproduce any company's proprietary technology.

## Docs

- [Project specification](docs/PROJECT_SPEC.md)
- [Learning roadmap and MVP critical path](docs/LEARNING_ROADMAP.md)
- [Architecture](docs/ARCHITECTURE.md) · [Stack decision](docs/decisions/0001-technology-stack.md)
- [Evaluation protocol](docs/EVALUATION_PROTOCOL.md)
- [Graph schema](docs/GRAPH_SCHEMA.md) · [Mathematical notes](docs/MATHEMATICAL_FOUNDATIONS.md)
- [Progress log](docs/PROGRESS.md)

## Definition of done

### Core MVP
- [ ] Graph representations implemented from scratch
- [ ] BFS and DFS implemented and tested
- [ ] Dijkstra implemented and tested
- [ ] PageRank implemented and verified
- [ ] Documents can be ingested
- [ ] Entities and relationships can be extracted
- [ ] Knowledge graph is constructed automatically
- [ ] Vector retrieval baseline works
- [ ] Graph retrieval works
- [ ] Hybrid retrieval works
- [ ] Results include source evidence
- [ ] Retrieval approaches have been evaluated
- [ ] Graph can be explored interactively
- [ ] Backend API works
- [ ] Critical tests pass
- [ ] README and technical documentation are complete

### Advanced portfolio version
- [ ] Knowledge graph persists in Neo4j
- [ ] Personalized PageRank retrieval works
- [ ] Node embeddings are trained
- [ ] Link prediction baselines are evaluated
- [ ] At least one graph neural network is implemented
- [ ] Spectral clustering experiments are completed
- [ ] Image ingestion and cross-modal retrieval work
- [ ] Ablation studies are completed
- [ ] Performance results are documented

### Research extension
- [ ] Random graph models are implemented
- [ ] Stochastic block models are understood and implemented
- [ ] Graphon mathematical foundations are understood
- [ ] Synthetic graphon samples are generated
- [ ] A basic graphon estimator is implemented
- [ ] Estimation experiments are evaluated
- [ ] Graphon limitations are documented
- [ ] Research report accurately reflects the completed work

## Local setup

Issue #1 covers this. Target: macOS, Python 3.12, `pip install -e ".[dev]"`.
