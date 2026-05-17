FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PATH="/root/.deno/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        ca-certificates \
        curl \
        git \
        git-lfs \
        build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deno.land/install.sh | sh

WORKDIR /workspace

COPY REMem/requirements.txt /tmp/remem-requirements.txt
COPY REMem/pyproject.toml /tmp/remem-pyproject.toml
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r /tmp/remem-requirements.txt

ENV PYTHONPATH=/workspace/REMem/src

CMD ["bash", "scripts/timelinekgqa/run_cached_trace.sh"]
