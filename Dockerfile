


FROM public.ecr.aws/docker/library/python:3.12-slim-bookworm@sha256:4b22c3e1e073d82a1c0d4ff6a4bd8d7bd967667ff46914ed728b9a1ba1c7ffbd

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN mkdir -p /app/out
WORKDIR /app
 
