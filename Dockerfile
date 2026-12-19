FROM node:22-bookworm-slim

ARG OPENCODE_VERSION=2.6.0
ARG TYPST_VERSION=0.15.1
ARG PDFCPU_VERSION=0.16.4
ARG UV_VERSION=0.14.0

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git jq ripgrep tmux xz-utils \
      poppler-utils qpdf pandoc \
      tesseract-ocr tesseract-ocr-eng tesseract-ocr-rus tesseract-ocr-osd \
      ghostscript python3 weasyprint ocrmypdf img2pdf imagemagick \
      pdfgrep libimage-exiftool-perl unpaper pngquant \
      fonts-dejavu-core fonts-liberation fonts-urw-base35 \
      python3-pypdf python3-pikepdf python3-fitz python3-reportlab \
      python3-pip python3-venv cmake pkg-config ninja-build \
      postgresql postgresql-client \
      unzip zip file less sqlite3 wget openssl build-essential \
 && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    case "$arch" in \
      amd64) typst_arch=x86_64 ;; \
      arm64) typst_arch=aarch64 ;; \
      *) echo "unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-${typst_arch}-unknown-linux-musl.tar.xz" -o /tmp/typst.tar.xz; \
    tar -xJf /tmp/typst.tar.xz -C /tmp; \
    install -m 0755 "/tmp/typst-${typst_arch}-unknown-linux-musl/typst" /usr/local/bin/typst; \
    rm -rf /tmp/typst*

RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    case "$arch" in \
      amd64) pdfcpu_arch=x86_64 ;; \
      arm64) pdfcpu_arch=arm64 ;; \
      *) echo "unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://github.com/pdfcpu/pdfcpu/releases/download/v${PDFCPU_VERSION}/pdfcpu_${PDFCPU_VERSION}_Linux_${pdfcpu_arch}.tar.xz" -o /tmp/pdfcpu.tar.xz; \
    mkdir -p /tmp/pdfcpu; \
    tar -xJf /tmp/pdfcpu.tar.xz -C /tmp/pdfcpu; \
    install -m 0755 "$(find /tmp/pdfcpu -type f -name pdfcpu | head -n1)" /usr/local/bin/pdfcpu; \
    rm -rf /tmp/pdfcpu*

RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    case "$arch" in \
      amd64) uv_arch=x86_64 ;; \
      arm64) uv_arch=aarch64 ;; \
      *) echo "unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://github.com/astral-sh/uv/releases/download/${UV_VERSION}/uv-${uv_arch}-unknown-linux-gnu.tar.gz" -o /tmp/uv.tar.gz; \
    tar -xzf /tmp/uv.tar.gz -C /tmp; \
    install -m 0755 "/tmp/uv-${uv_arch}-unknown-linux-gnu/uv" /usr/local/bin/uv; \
    install -m 0755 "/tmp/uv-${uv_arch}-unknown-linux-gnu/uvx" /usr/local/bin/uvx; \
    rm -rf /tmp/uv*

RUN npm install --global "@opencode/cli@${OPENCODE_VERSION}" \
 && npm cache clean --force

ARG LOCUS_UID=1000
ARG LOCUS_GID=1000

RUN set -eux; \
    userdel --remove node 2>/dev/null || true; \
    groupdel node 2>/dev/null || true; \
    groupadd --gid "${LOCUS_GID}" locus; \
    useradd --create-home --uid "${LOCUS_UID}" --gid "${LOCUS_GID}" --shell /bin/bash locus; \
    mkdir -p /home/locus/.config/opencode /home/locus/.local/share /home/locus/.local/state /home/locus/.cache; \
    chown -R locus:locus /home/locus; \
    chmod 0777 /home/locus /home/locus/.config /home/locus/.config/opencode /home/locus/.local /home/locus/.local/share /home/locus/.local/state /home/locus/.cache

COPY opencode.json /etc/locus/opencode.json
COPY TOOLS.md /etc/locus/TOOLS.md
COPY AGENTS.md /etc/locus/AGENTS.md
COPY skills /opt/locus/skills
RUN cp /etc/locus/opencode.json /home/locus/.config/opencode/opencode.json \
 && chown locus:locus /home/locus/.config/opencode/opencode.json \
 && chmod 0644 /home/locus/.config/opencode/opencode.json

RUN mkdir -p /mounts \
 && git config --system --add safe.directory '*'

COPY entrypoint.sh /usr/local/bin/locus-entrypoint
COPY bashrc /etc/locus/bashrc
COPY tmux.conf /etc/locus/tmux.conf
RUN chmod 0755 /usr/local/bin/locus-entrypoint

ARG BUILD_HASH=dev
LABEL org.locus.build-hash="${BUILD_HASH}"

ENV HOME=/home/locus \
    PATH="/usr/lib/postgresql/15/bin:${PATH}" \
    XDG_CONFIG_HOME=/home/locus/.config \
    XDG_DATA_HOME=/home/locus/.local/share \
    XDG_STATE_HOME=/home/locus/.local/state \
    XDG_CACHE_HOME=/home/locus/.cache

USER locus

ENTRYPOINT ["/usr/local/bin/locus-entrypoint"]
