# Graph schema — to be designed by Gerald in issue 16

Claude reviews this design before any construction code is written (issue 17 is blocked on it).

Fill in, for each node and edge type you keep:

| Type | Identifier rule | Attributes | Direction | Weight meaning | Confidence | Provenance | Dedup rule | Update behaviour |
|---|---|---|---|---|---|---|---|---|
| | | | | | | | | |

Start from the smallest set that answers your evaluation questions. Candidate node types are Document, Chunk, Entity, Concept, Topic, Image, AudioSegment and VideoSegment. Candidate relationship types are CONTAINS, MENTIONS, CO_OCCURS_WITH, SEMANTICALLY_SIMILAR, RELATED_TO, CITES, BELONGS_TO, DEPICTS and TRANSCRIPT_OF. Justify each one you keep.
