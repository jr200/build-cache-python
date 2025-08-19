FROM python:3.12 AS builder

LABEL maintainer="jr200 <jr200@users.noreply.github.com>"
LABEL org.opencontainers.image.source=https://github.com/jr200/build-cache-python

ARG POETRY_VERSION=2.1.4

RUN useradd -u 1000 -d /app -m -s /bin/bash app_user

# Switch to app_user before installing Rust
USER app_user
WORKDIR /app

ENV POETRY_VIRTUALENVS_CREATE=true \
    POETRY_VIRTUALENVS_IN_PROJECT=true \
    POETRY_VIRTUALENVS_USE_POETRY_PYTHON=true \
    POETRY_NO_INTERACTION=1 \
    POETRY_REQUESTS_TIMEOUT=240 \
    POETRY_REQUESTS_MAX_RETRIES=3 \
    PIP_DEFAULT_TIMEOUT=240 \
    XDG_CACHE_HOME=/app/.cache \
    PATH="/app/.venv/bin:/app/.local/bin:/app/.cargo/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    CARGO_BUILD_JOBS=1 RUSTFLAGS="-C codegen-units=1"

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal && \
    curl -sSL https://install.python-poetry.org | python3 - --version ${POETRY_VERSION}

COPY --chown=app_user:app_user README.md pyproject.toml poetry.lock* ./

RUN poetry install --only main --no-root -vvvv

ENTRYPOINT ["/bin/bash"]