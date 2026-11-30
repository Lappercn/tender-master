# ==============================================================================
# Stage 1: 构建 Vue 3 + Element Plus 可视化管理台静态产物
# ==============================================================================
FROM node:20-alpine AS web-builder

WORKDIR /web

ARG NPM_REGISTRY=""
COPY console/web/package.json console/web/package-lock.json ./
RUN --mount=type=cache,target=/root/.npm \
    if [ -n "$NPM_REGISTRY" ]; then npm config set registry "$NPM_REGISTRY"; fi \
    && npm ci --prefer-offline

COPY console/web/ ./
RUN npm run build

# ==============================================================================
# Stage 2: Python 依赖，可与前端及系统依赖并行安装
# ==============================================================================
FROM python:3.12-slim-bookworm AS python-base
FROM python-base AS python-deps

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
WORKDIR /app

ARG UV_INDEX_URL=""
COPY pyproject.toml uv.lock ./
RUN --mount=type=cache,target=/root/.cache/uv \
    export UV_LINK_MODE=copy UV_COMPILE_BYTECODE=1; \
    if [ -n "$UV_INDEX_URL" ]; then \
        uv export --frozen --no-dev --no-emit-project --quiet --output-file /tmp/requirements.txt \
        && uv venv .venv \
        && uv pip sync --default-index "$UV_INDEX_URL" --require-hashes /tmp/requirements.txt; \
    else \
        uv sync --frozen --no-dev; \
    fi

# ==============================================================================
# Stage 3: Chromium 无头浏览器及应用运行环境
# ==============================================================================
FROM python-base

ARG APT_MIRROR=""
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    if [ -n "$APT_MIRROR" ]; then \
        sed -i "s|http://deb\.debian\.org|${APT_MIRROR%/}|g" /etc/apt/sources.list.d/debian.sources; \
    fi \
    && rm -f /etc/apt/apt.conf.d/docker-clean \
    && apt-get update \
    && apt-get install -y --no-install-recommends -o Binary::apt-get::APT::Keep-Downloaded-Packages=true \
        ca-certificates \
        chromium \
        chromium-driver \
        curl \
        fonts-wqy-zenhei \
        libgl1 \
        libglib2.0-0 \
        libgomp1 \
        tini

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONIOENCODING=utf-8 \
    UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    TZ=Asia/Shanghai \
    CHROME_PATH=/usr/bin/chromium \
    CHROMEDRIVER_PATH=/usr/bin/chromedriver \
    CRAWL_HEADLESS=1 \
    API_HOST=0.0.0.0 \
    PATH="/app/.venv/bin:$PATH"

WORKDIR /app

COPY --from=python-deps /bin/uv /bin/uvx /bin/
COPY --from=python-deps /app/.venv /app/.venv
COPY . .
COPY --from=web-builder /web/dist /app/console/web/dist

RUN mkdir -p /app/files /app/runtime /app/spool

EXPOSE 8788 8787

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["python", "manage.py", "console"]
