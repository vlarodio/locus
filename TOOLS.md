# Sandbox toolchain

The root filesystem is read-only: write only to `/mounts`, `/tmp`, and `/home/locus`. Prefer the installed tools below.

## PDF and documents

- `poppler-utils`: `pdftotext`, `pdfinfo`, `pdftoppm`, `pdftocairo`, `pdftohtml`, `pdftops`, `pdfunite`, `pdfseparate`, `pdfimages`, `pdfdetach`, `pdffonts`, `pdfsig`.
- `qpdf`: merge, split, encrypt/decrypt, linearize, repair.
- `pdfcpu`: forms, stamps, watermarks, page operations, validation.
- `ghostscript` (`gs`): compress, PostScript, PDF/A.
- `ocrmypdf` (tesseract `rus+eng`, OSD), `unpaper`, `pngquant`.
- `img2pdf`, `pdfgrep`, `exiftool`.
- `typst`: generate PDF from `.typ`.
- `weasyprint`: HTML/CSS to PDF (`pandoc --pdf-engine=weasyprint`).
- `pandoc`: Markdown to DOCX/HTML (no PDF engine).
- `imagemagick` (`convert`): images only; PDF coder is disabled by Debian policy.

## Python

- `python3`, `venv`, `pip`, `uv`, `uvx`; `pypdf`, `pikepdf`, `fitz` (PyMuPDF), `reportlab`.

## Base

- `git`, `curl`, `wget`, `jq`, `ripgrep` (`rg`), `tmux`, `node`, `npm`, `opencode`.
- `unzip`, `zip`, `file`, `less`, `sqlite3`, `openssl`, `build-essential` (gcc/g++/make), `cmake`, `pkg-config`, `ninja-build`, `postgresql`.
- Fonts: DejaVu, Liberation, URW base35.

## Tests

- `uv`/`pip` for project deps; `pytest` installed per project.
- `initdb`, `pg_ctl`, `createdb`, `psql` for local PostgreSQL.

## Limits

- No LaTeX (pandoc cannot produce PDF); no LibreOffice (no DOCX/PPTX/XLSX to PDF); no headless browser.
