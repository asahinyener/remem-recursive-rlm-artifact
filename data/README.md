# Data

Large datasets are not checked into this artifact repository.

For the packaged TimelineKGQA demo, place these files here:

```text
data/timelinekgqa/Datasets/unified_kg_cron.json
data/timelinekgqa/Datasets/unified_kg_cron_questions_all.json
```

The runner reads this path by default. To use a different location, set:

```bash
TIMELINEKGQA_DATASET_DIR=/path/to/timelinekgqa/Datasets
```

The checked-in reference trace under `docs/artifacts/traces/` is enough to inspect the recorded run without downloading the dataset.
