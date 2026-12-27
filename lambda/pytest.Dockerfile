FROM ghcr.io/astral-sh/uv:0.13.5@sha256:32a7bb39b496babbd997b0a39a4d66c126bdaf5661b302bf6f06abda8deca6ff AS uv

FROM python:3.15-bookworm@sha256:24821a1f4b9c4e486aa3f4229dee2c509587aa71e52141ed8bb7aca96f83ab14

RUN mkdir /app

WORKDIR /app

COPY pyproject.toml uv.lock ./

ENV PATH="/app/.venv/bin:$PATH"

RUN --mount=from=uv,source=/uv,target=/bin/uv \
    uv sync --frozen
