FROM postgres:16-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends git libicu72 libunwind8 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.13.10 /uv /usr/local/bin/uv
COPY --from=mcr.microsoft.com/powershell:7.5-debian-12 /opt/microsoft/powershell/7 /opt/microsoft/powershell/7
RUN ln -s /opt/microsoft/powershell/7/pwsh /usr/local/bin/pwsh

ENV POSTGRES_DB=agregation_bibliography \
    PGDATABASE=agregation_bibliography \
    PGUSER=postgres \
    PGHOST=/var/run/postgresql \
    DATABASE_URL="dbname=agregation_bibliography user=postgres host=/var/run/postgresql" \
    UV_PYTHON_INSTALL_DIR=/opt/uv/python \
    UV_PROJECT_ENVIRONMENT=/opt/project-venv \
    UV_LINK_MODE=copy \
    PATH=/opt/project-venv/bin:$PATH

WORKDIR /opt/project
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --python 3.14

COPY sql/0[1-8]_*.sql /docker-entrypoint-initdb.d/
COPY . /workspace/
WORKDIR /workspace

CMD ["postgres", "-c", "listen_addresses="]
