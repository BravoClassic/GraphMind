# Evaluation protocol (v0.1 — rules only; Gerald fills in the details in issues 53–56)

## Fixed rules

1. **Split before you look.** The query set is split into `dev` (tuning) and `test` (reported) *before* any retrieval method is run. The test split is touched once per final comparison.
2. **Same corpus, same chunks, same k** for every method in a comparison.
3. **Seeds and configs are committed.** Every reported number links to `experiments/configurations/<run>.yaml` and `experiments/results/<run>.json`.
4. **All runs are reported**, including the ones where graph retrieval loses.
5. **Multi-source questions** are scored on whether *all* required evidence chunks are retrieved (full-support recall), not just one.
6. **Question writing is method-blind.** Write questions from the documents, not from the graph, so the set does not favour graph retrieval.
7. **Uncertainty.** With 40–80 queries, report bootstrap 95% CIs (or paired tests) on the headline metric.
8. **Latency** is measured warm, median and p95, on the same machine, with the hardware recorded.

## To be defined by Gerald

- [ ] Question categories and target counts (53)
- [ ] Annotation procedure and who checks it (53)
- [ ] Metric definitions with worked examples (54)
- [ ] Primary metric for the central research question (55)
- [ ] Ablation grid (56)
