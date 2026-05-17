.PHONY: preflight run docker-build docker-run

preflight:
	PYTHONPATH=REMem/src python scripts/timelinekgqa/check_reproduction.py

run:
	bash scripts/timelinekgqa/run_cached_trace.sh

docker-build:
	docker build -f docker/Dockerfile -t remem-recursive-rlm-artifact .

docker-run:
	docker run --rm -it \
		--env-file .env \
		-v "$$(pwd)":/workspace \
		-w /workspace \
		remem-recursive-rlm-artifact \
		bash scripts/timelinekgqa/run_cached_trace.sh
