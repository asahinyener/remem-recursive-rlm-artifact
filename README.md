# ReMem Recursive RLM Artifact

This repository packages the TimelineKGQA recursive RLM demo separately from the upstreamable ReMem code branch.

The ReMem fork is included as a pinned submodule at `REMem/`. The blog, reference trace, visualization, Docker setup, and data notes live in this artifact repository.

## Layout

```text
REMem/      # pinned submodule: code-only ReMem branch
docs/       # site, blog post, trace visualization, reference trace
scripts/    # artifact runners and preflight checks
data/       # dataset placement notes; large data is not checked in
docker/     # container runtime for the artifact
```

## Clone

```bash
git clone --recurse-submodules https://github.com/asahinyener/remem-recursive-rlm-artifact.git
cd remem-recursive-rlm-artifact
```

If the submodule was not cloned:

```bash
git submodule update --init --recursive
```

## Data

Place TimelineKGQA files under:

```text
data/timelinekgqa/Datasets/
  unified_kg_cron.json
  unified_kg_cron_questions_all.json
```

See `data/README.md`.

## Run

Create `.env` in this repository root:

```bash
OPENAI_BASE_URL=https://api.openai.com/v1
OPENAI_MODEL=gpt-4o-mini
OPENAI_API_KEY=...
OPENAI_EMBEDDING_MODEL=text-embedding-3-small
LITELLM_DROP_PARAMS=true
```

Run the preflight:

```bash
make preflight
```

Run the cached demo path:

```bash
make run
```

## Docker

Build and run:

```bash
make docker-build
make docker-run
```

The container mounts this repository at `/workspace`, so local `.env`, `data/`, `docs/`, and `outputs/` remain on the host.

## Blog

Open:

```text
docs/blog/knowledge-graphs-recursive-rlm.html
```

The reference trace and visualization are under:

```text
docs/artifacts/
```
