# Repository Guidelines

## Project Overview

`E:/Translate` ("坟头草译") 把外文书译成中文成品。**2026-12-19 起进入 Typst 阶段**：旧 Python 管线脚本已从仓库删除，翻译由子 agent 直接完成（`hc:` 免费模型仅作辅助），新书用 **Typst** 写作并用 `typst compile` 产出 PDF，插图用 CeTZ 重绘。历史 EPUB（128 本）保留在 `out/`，旧数据/文档归档在 `archive/`。

Current editorial direction (supersedes the public-domain/literary-only wording in `README.md`):

- Select beyond public-domain and strictly literary books: widen publication years and themes.
- **版权/许可协议不设限**：CC BY-NC / BY-NC-ND / 保留所有权利（All rights reserved）的商业教材与专著都可选译，授权由公司后续统一解决；只需能取得全书原文、且优先无完整中译的 2018+ 前沿/高阶书。
- Keep finding and translating new books; do not stop after one completed book.
- Prefer natural, idiomatic Chinese; eliminate translationese ("翻译腔").
- Use subagents for parallel book scouting, research, translation, and polish work.
- Do thorough, evidence-backed work; avoid superficial edits or token checks.

Final deliverables live in `out/` (历史 `书名（坟头草译）.epub`；新书 `书名（坟头草译）.pdf` 及其 Typst 源)。当前目录布局：

- `books/` — 原始书稿（本地，gitignored；可放在此或由子 agent 下载到 `work/typst/<book>/raw/`）
- `out/` — 成品（EPUB / PDF）
- `pipeline_typst/<book>/` — 新书 Typst 源工程（可重放，tracked）
- `work/typst/<book>/` — 新书中间产物（`raw/`、`extracted/` 等，gitignored）
- `work/scratch/` — 临时文件/探测结果；`work/legacy/` — 旧管线中间产物
- `docs/` — `reviews/`、`repairs/`、`notes/`
- `archive/` — 旧管线归档数据（批量译文、修订 JSON、报告等）
- `AGENTS.md`、`README.md`、`MEMORY.md`、`LICENSE`

## Architecture & Data Flow

> 以下 1–4 为旧 Python/EPUB 管线说明（脚本已于 2026-12-19 删除，仅作历史与 `archive/` 数据参考）；当前新书流程见本文件「Typst 排版（2026-12-19 起）」。
1. **Extract / fetch** — source EPUB/PDF/FB2/TXT -> chapter JSON with `{id, title_en, title_zh, blocks}`; blocks are `{"type":"p","text":...}` or `{"type":"verse","lines":[...]}`. （旧路径：`pipeline/extract.py`, `pipeline_gutenberg/extract_gutenberg.py`, `pipeline_new/epub_extract.py`。）
2. **Plan and translate** — per-chapter `analysis.txt`, `chunks.json`, and `chunkNN/` directories. Drivers (`pipeline/run.py`, `pipeline_new/run_new.py`, `pipeline_whale/run.py`, etc.) use `ThreadPoolExecutor`. `workflow*.py` runs staged LLM prompts (draft -> critique -> revised draft -> review -> final -> optional proofread -> deterministic cleanup -> structure repair). Accepted text is saved as `chunkNN/final.txt` with `meta.json`; chapter output is assembled to `chapter.md`. Chunk finals are a source of truth.
3. **Terminology, style, and cleanup** — `glossary.py` injects only relevant name/term pairs per chunk; `style.py` carries the Chinese prose/format contract. Deterministic cleanup and repairs live in `postprocess.py`, `hygiene.py`, `normalise_quotes.py`, `fix_quotes.py`, `normalize_names.py`. Guarded LLM polish and alignment live in `polish.py`, `polish2.py`, `audit_polish.py`, and `pipeline_polish/`.
4. **Assemble and QA** — shared builders (`pipeline_build/build_all.py`, `build_gutenberg.py`, `build_pub.py`) and per-book/batch builders write EPUBs to `out/`. Revisions in `pipeline_gutenberg/revisions/<book>.json` override extracted/translated content before packaging. Mechanical gates and semantic spot checks run afterward.

Architecture characteristics:

- **No Python package**: scripts are standalone, with no `__init__.py`. Siblings are imported by bare module name, so run from the script directory or rely on an explicit `sys.path.insert(...)` as newer pipelines do.
- **Forked pipelines are the norm**: `pipeline/` is the original/reference implementation; other `pipeline_*` directories are book-, series-, or batch-specific adaptations with their own `llm.py`/`providers.py`/prompts and hardcoded paths, titles, and chapter maps. Reuse by adapting the nearest existing pipeline rather than assuming one shared library.
- **LLM boundary**: calls go through local OpenAI-compatible gateway or namespaced provider clients. Model IDs use `namespace:model` (for example `lc:`, `ox:`, `oxd:`, `xm:`, `css:`, `qw:`, `ds:`, `hc:`, `hm:`). Clients support model pools, retry/fallback, per-namespace semaphore limits, optional `reasoning_effort`, and JSONL request logs. When the local `:8317` gateway is down, verify current channels with a real round-trip before launching a book; `hc:` uses hcnsec, `hm:` uses cc-switch-mini-max-en.
- **Prompts are data contracts**: Chinese prompts wrap source/draft/result in XML-like tags (`<source>`, `<draft>`, `<refined_final_translation>`, etc.). Outputs are validated for tag extraction, truncation, reasoning leakage, paragraph/verse counts, CJK presence, length ratios, and canonical glossary names.

## Key Directories

- `pipeline/` — reference pipeline: extraction, chunking/translation workflow, LLM/provider clients, glossary/style, cleanup, polish, evaluation, assembly.
- `pipeline_build/` — shared EPUB3 builders and mechanical QA gates (`build_all.py`, `verify_epub.py`, `qa_gate.py`, `clean_check.py`, `typo_check.py`, `scan_*.py`).
- `pipeline_gutenberg/` — Project Gutenberg/Australia fetch/metadata/structure/extract flow, prompt profiles (`essay_prompts.py`, `sketch_prompts.py`, `fiction_prompts.py`), and tracked rebuild truth in `revisions/`. `run_all.py` supports per-book `exclude`, `profile`, synopsis preservation, source-hash chunk invalidation, and environment-selectable model pools.
- `pipeline_polish/` — batch polish engine, alignment/indexing, drift detection, term/name checks, sampling spot checks.
- `pipeline_fix/`, `pipeline_overhaul/`, `pipeline_new/` — audit-driven fixes, whole-book rework/copyright text, newer extraction/run/assembly flow.
- `pipeline_whale/`, `pipeline_pub/`, `pipeline_proust/`, `pipeline_private/` — series- or book-specific translation/build workflows (`pipeline_private/books.py` holds public/private book metadata).
- `pipeline_batch_20261117/`, `pipeline_batch_20261124/` — self-contained short-story batches and per-book builders; 2026-11-17 includes tracked sources/translations/QA docs.
- `pipeline_multilang/` — independent multilingual reusable-segment translation stress test (`multilang.py`, `langpool.py`, `encode.py`).
- `books/` — local source files (ignored); `work/` — intermediates, caches, logs, polish artifacts (ignored); `out/` — tracked final EPUBs.
- `docs/` — per-book reviews/repairs, quality audits, polish brief/ledger, API status, pipeline retrospectives; `MEMORY.md` is the chronological engineering log.

## Development Commands

Run from the repository root on Windows. Prefer `python -X utf8 ...` (not `python3`, which is a stub on this machine). Many scripts also expect local env vars described below.

Core reference flow:

```bash
python -X utf8 pipeline/extract.py
python -X utf8 pipeline/run.py --chapters all --workers 4 \
  --writer <model> --critic <model> --reviewer <model>
python -X utf8 pipeline/polish.py --all --dry   # preview; --apply writes
python -X utf8 pipeline/assemble.py
```

Shared EPUB build:

```bash
python -X utf8 pipeline_build/build_all.py --list
python -X utf8 pipeline_build/build_all.py --books <key>
python -X utf8 pipeline_build/build_all.py --all
python -X utf8 pipeline_build/build_gutenberg.py <book>
python -X utf8 pipeline_build/build_pub.py <key>...
```

Gutenberg workflow:

```bash
python -X utf8 pipeline_gutenberg/fetch.py [--force]
python -X utf8 pipeline_gutenberg/extract_gutenberg.py --all
python -X utf8 pipeline_gutenberg/verify_extract.py
python -X utf8 pipeline_gutenberg/run_all.py --all --workers 150
```

Batch and multilingual workflows:

```bash
python -X utf8 pipeline_batch_20261117/build.py            # --second | --egerton
python -X utf8 pipeline_batch_20261117/build_schwob.py
python -X utf8 pipeline_batch_20261124/build.py            # or build_<code>.py
python -X utf8 pipeline_multilang/multilang.py prepare|translate|assemble|verify|reassign
python -X utf8 pipeline_polish/run_polish_all.py --dry-run  # or --all / --corpora gutenberg
```

Check individual scripts for hardcoded book keys, work directories, and extra flags before reuse.

## Code Conventions & Common Patterns

- **Language/runtime style**: Python 3.13. `snake_case` functions, module-level `UPPER_CASE` constants for paths/limits/prompts, `from __future__ import annotations` and type hints in newer modules. Chinese prompts/comments and English identifiers are both normal. CLI scripts reconfigure stdout to UTF-8 or rely on `-X utf8`.
- **Standard library first**: use `requests` for HTTP and stdlib `urllib`/`json`/`re`/`zipfile`/XML where present. Build EPUBs directly with `zipfile` and XML strings; do not introduce `pandoc`, Calibre, or external EPUB tooling without need.
- **LLM calls and providers**: `pipeline/llm.py` and `pipeline/providers.py` define the reference pattern: env-selected endpoint/keys, model-pool fallback, backoff retries, semaphore concurrency caps, JSONL call logs, `LLMError` after exhaustion. Follow existing namespace/model selection rather than hardcoding credentials; secrets belong in environment variables or ignored `models.json`.
- **Validation and degradation**: validate model output before accepting it. Common checks: required tags, no markdown fence/reasoning leak, truncation continuation, CJK presence, source/output paragraph and verse-count agreement, length ratio, and glossary-name presence. On failure, retry with another model, repair structure, or keep the previous draft; record skipped/failed stages in `meta.json`.
- **Resume and caching**: stage artifacts and cache files are written under `work/`; resume usually checks whether `final.txt` or a cached range JSON exists. Support `--dry`/`--dry-run` versus `--apply`, and keep enough metadata/logs to inspect failures.
- **Editable persistence**: chapter/chunk paragraphs are one paragraph per line with blank lines between; preserve paragraph breaks, verse line breaks, italics markers such as `⟦i⟧…⟦/i⟧`, footnotes, and chapter/TOC text. JSON is written with stable indentation/newlines (`newline=''`).
- **Polish discipline**: follow `docs/POLISH_BRIEF_2026-11-25.md`. Polishing is minimal-edit, not retranslation: fix unreadable grammar, stacked `的`, foreign syntax calques, ambiguous pronouns, inconsistent names/terms/titles, hard errors, and typography. Do not alter plot, add/remove content, or annotate. Use unique-substring replacements with `assert text.count(old) == 1`, back up first (`*.bak_YYYYMMDD`), avoid whole-file rewrites, and leave scripts replayable.
- **Quality principle**: faithfulness > literary quality > readability. Mechanical gates precede semantic judgment; record decisions/fixes as replayable scripts or data (for example `fixes.json`, revision JSON) rather than only editing generated finals. Avoid translationese and preserve natural Chinese prose.
- **Parallel agent work**: delegate independent book research, source validation, translation slices, polish passes, and QA reviews to subagents; integrate their outputs and verify the resulting EPUB/text.

## Important Files

| Path | Purpose |
| --- | --- |
| `README.md` | Repository overview, workflow stages, env vars, latest batch commands (some counts/scope wording are stale). |
| `MEMORY.md` | Long chronological engineering log of decisions, failures, and acceptance results. |
| `pipeline/run.py`, `pipeline/workflow.py` | Reference chapter driver and staged chunk translation workflow. |
| `pipeline/llm.py`, `pipeline/providers.py` | Gateway/provider dispatch, retries, limits, logging. |
| `pipeline/glossary.py`, `pipeline/style.py` | Canonical names and Chinese style/format contract. |
| `pipeline/postprocess.py`, `pipeline/hygiene.py`, `pipeline/fix_quotes.py`, `pipeline/normalise_quotes.py`, `pipeline/normalize_names.py` | Deterministic cleanup/quote/name fixes. |
| `pipeline/polish.py`, `pipeline/polish2.py`, `pipeline/audit_polish.py` | Guarded LLM polish, alignment-tolerant polish, faithfulness audits. |
| `pipeline_build/build_all.py`, `build_gutenberg.py`, `build_pub.py` | Main EPUB builders and metadata lookup. |
| `pipeline_gutenberg/books_meta.py`, `pipeline_private/books.py` | Book registries/metadata used by builders. |
| `pipeline_gutenberg/{extract_gutenberg,extract_html,run_all}.py` | Text/HTML extraction, chunk planning, resumable translation driver. |
| `pipeline_gutenberg/{essay,sketch,fiction}_prompts.py` | Literary/non-fiction prompt profiles selected by registry `profile`. |
| `pipeline_build/titles_src.py` | Curated source-heading → Chinese title lookup used by EPUB assembly. |
| `pipeline_gutenberg/revisions/*.json` | Tracked content overrides/revisions applied during rebuilds. |
| `pipeline_build/qa_gate.py`, `verify_epub.py`, `clean_check.py`, `typo_check.py`, `scan_*.py` | Mechanical QA and defect scanners. |
| `docs/POLISH_BRIEF_2026-11-25.md`, `docs/POLISH_LEDGER.md` | Shared polish rules and per-book progress. |
| `docs/API_STATUS.md`, `docs/experience.md`, `docs/PIPELINE_REVIEW.md` | Model-channel status and engineering lessons. |
| `pipeline_overhaul/copyright.py` | Shared copyright-page text (`TEXT`/`TEXT_PRIVATE`). |
| `pipeline_batch_20261117/`, `pipeline_batch_20261124/` | Batch-specific sources, truth data, builders, and QA. |
| `work/work_batch_20261124/paras_tool.py`, `work/work_pub/piece_tool.py` | Local helpers for listing/showing/backing up polish units. |

## Runtime/Tooling Preferences

- **Required runtime**: Python 3.13 on Windows; invoke `python`. Use `-X utf8` or `PYTHONIOENCODING=utf-8` for Chinese console output.
- **Typst 排版（2026-12-19 起）**：
  - 之后的新书排版/文档写作统一用 **Typst**（`.typ`），不要再用 LaTeX 语法或旧 HTML 拼装那一套；本机 `typst` 0.15.1 已装，AI 用 Typst skill 已装到 `~/.agents/skills/typst/`（来源 `lucifer1004/claude-skill-typst`，含 `SKILL.md`、语法/排版/表格/学术/migration 文档、API 与宏包搜索脚本）。写 `.typ` 前先读该 skill 的 `SKILL.md` 对应章节；用 `typst compile` 验证，按需导出 HTML/PNG/pdftotext 检查。
  - 数学公式写 Typst 数学（`$...$`），不做 Unicode 上下标近似；中文排版设 `#set text(lang: "zh")`，注意中文字体、标点、段落缩进与外文字体回退。
  - **插图重绘**：需要插图时用 **CeTZ**（`@preview/cetz`，当前 0.5.x）重绘而非截位图；CeTZ 代码要简洁、优雅、结构清晰，并写**中文注释**。每次编译成功后都要把渲染出的图与原图/参考图做视觉对比（导出 PNG 并用图像查看，核对布局、标注、比例、线型与文字），不一致就迭代重绘，直到忠实原图。**禁止直接放从原 PDF 裁出的带英文正文/英文图注的位图**（会截断、带入页眉页脚）；裁图必须紧贴图形边界，示意图一律 CeTZ 重绘并中文化。
  - **统一中文版式契约（2026-12-19 起，所有书强制）**：
    - 字体回退栈：`#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.2–10.5pt, lang: "zh", region: "cn")`（西文用 Times New Roman，中文回退思源宋体；不要只设 `Noto Serif SC`，否则英文弯引号/标点会出现异常间距）；标题用 `Noto Sans SC`。
    - Typst 的 `par.leading` 是**行间附加空隙**，不是行高倍数：中文正文用 `0.82–0.9em`（默认约 0.65em），图注/表格/引用块用 `0.7–0.78em`；**禁止 `leading: 1.3em` 以上**（会导致行距翻倍）。
    - 首行缩进全局 `#set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))`；标题、图注、表格、公式、列表内 `first-line-indent: 0pt`。
    - 图注/表注：位于固定宽度块（约 88%）内，正文式两端对齐、行距 0.72em，不要用 `align(center)` 让多行图注逐行居中。
    - 列表项：用 `grid(columns: (auto, 1fr))` 或与标号等宽悬挂缩进（约 1.05em），禁止把 `1.` 写进正文却配 1.5–2.7em 悬挂缩进（换行错位）。
    - 参考文献：`grid(columns: (auto, 1fr), column-gutter: 0.45em)` + 9.2–9.6pt，西文优先 Times New Roman，按组加小标题；编号条目对齐、悬挂清晰。
    - 交叉引用：译文不得出现 `第?节/第?页/图?`；原文的 Sec./Eq./Fig./page 引用要按语义落到 `第 X 节/式 X/图 X`（不能统一译成「页」）；编译后扫描 PDF 文本确认无 `?`。
    - 数学：不得残留 `""_(...)` / `""^(...)` 空基上下标（`"H" ""_(2) "O"` 会排成 H 2 O）；写 `"H"_2"O"`、`10^(-4) "K"`、`°"C"`；`\!` 负细空格是 `#h(-0.17em)` 左右，不是 `#h(-1em)`。
  - **交付前强制视觉 QA（编译成功≠完成）**：每本书必须用 `pymupdf` 渲染并实际查看至少 8 类代表页 —— 封面、目录、正文跨页、含行间公式页、图页（每个 CeTZ 图单独渲染）、长图注页、表页、参考文献页；检查行距、缩进、标题层级、断页、重叠/裁切、英文字符串残留。再跑文本级扫描：`?`/`[[`/`@ref`/`""_(`/`\ref`/`TODO`/`{{`、PDF 书签数、页数、字体嵌入。子 agent 报告必须附这些实际渲染检查的结论，不能只报「compile 0 errors」。**每次启动新的译书 subagent，必须让它先读 `skills/typst-book-zh/SKILL.md`（同步安装于 `~/.agents/skills/typst-book-zh/SKILL.md`）：内含统一版式契约、TeX 零残留、完整性审计、8 类页视觉抽查、常见返工案例与任务模板。**
  - **元信息自动化（2026-12-21 起，所有新书交付必做）**：每本 `pipeline_typst/<book>/meta.json` 是中文书名、原书名、作者、译者、原出版社/年份/ISBN/DOI、简介与关键词的 source of truth。新书完成后先运行 `python -X utf8 pipeline_typst/tools/book_meta.py sync --project <book> --all`：自动抽取/合并 `meta.json`，把 DocInfo + XMP + `/Lang` 写入 `out/<中文书名>（坟头草译）.pdf`，并刷新 `out/metadata/{books.json,books.csv,books.html,book_meta_autofill.user.js,books/<id>.json}`（`books.html` 供手动复制，Tampermonkey 脚本在任意上传页按标签/placeholder 自动填表并会从 GitHub raw 拉取最新 `books.json`）。抽取有误时直接改 `meta.json`（或在 `book_meta.py` 的 `CURATED_FIXES` 登记），再跑 `apply --project <book> --all` 重新导出；`extract --all --force` 会重扫全部 PDF（约 3 分钟，仅在改抽取规则时用）。`report -v` 可查看各字段覆盖率。
- **Required runtime**: Python 3.13 on Windows; invoke `python`. Use `-X utf8` or `PYTHONIOENCODING=utf-8` for Chinese console output.
- **Dependencies**: no manifest, lockfile, or setup config exists. Inferred third-party packages are `requests`, `lxml`, and `pymupdf`; `opencc` is optional (some gates silently skip it). Most scripts otherwise use the standard library.
- **External commands**: EPUB generation is pure Python (`zipfile` + XML). Shell/PowerShell helpers exist in `pipeline/supervise.sh`, `pipeline/kill_all.ps1`, and `pipeline_proust/assemble_when_done.sh` and may expect local processes such as a proxy at `127.0.0.1:8317` or `/e/tools/freeai/cliproxy/cli-proxy-api.exe`.
- **Model endpoints/config**:
  - `FREEAI_BASE` (default `http://127.0.0.1:8317`), `FREEAI_KEY`, `FREEAI_LOG`.
  - `MODELS_JSON` (default `models.json`; some legacy clients hardcode `C:\Users\hp\.pi\agent\models.json`).
  - Provider keys/options include `CSSM_KEY`, `GOOGLE_API_KEY`, `LOCAL_PROXY` (default `http://127.0.0.1:7897`), `AIHORDE_KEY`, `PROVIDER_TIMEOUT`, `OX_PACE_SECONDS`.
  - Workflow/polish overrides include `DADEUMI_{EXPR,LEAN,POLISH,SECOND,PROOF}`, `POLISH_{MODEL,POOL,CONCURRENCY,GLOBAL_CONCURRENCY}`, `WF_TIMEOUT`, `WF_RETRIES`, `WF_ANALYSIS_TOKENS`, `WF_FIRST_TOKENS`, `GUT_WRITER`, `GUT_AUDITOR`, `GUT_POLISHER`, `HCN_REASONING_EFFORT`, `MULTILANG_MODEL`, `PROUST_*`, and `PUB_WRITER`.
- **Portability caveat**: many older scripts hardcode `E:/Translate/...`, book keys, titles, chapter maps, or `work/...` directories. Adjust these before reusing a script for a new title. `books/`, `work/`, `scratch/`, `_bak/`, `*.bak_*`, logs, `models.json`, `.env`, and root `_*.py` are gitignored.

## Testing & QA

There is no pytest/unittest suite, CI workflow, coverage configuration, or test manifest. Verification is script-based, often with inline assertions and LLM audits. Treat all gates and audits as evidence, not proof of literary accuracy.

After any rebuild, run the mechanical gates from the repo root:

```bash
python -X utf8 pipeline_build/verify_epub.py    # EPUB structure/XML/nav/residue/copyright; exit 1 on errors
python -X utf8 pipeline_build/typo_check.py     # quotes, punctuation, spacing, repeated paragraphs; exit 1
python -X utf8 pipeline_build/clean_check.py    # Latin leaks, untranslated text, markup leaks; exit 1
python -X utf8 pipeline_build/qa_gate.py        # batch JSON/EPUB residue gate; exit 1 on failures
```

Additional checks:

- Historical "three-green" baseline: `verify_epub.py` + `typo_check.py` + `clean_check.py`; `qa_gate.py` supplements it.
- `pipeline_build/scan_licence.py`, `scan_lost.py`, `scan_meta.py`, `scan_dups.py` — targeted scans; some report-only and exit `0`, so inspect output rather than relying on exit status.
- `pipeline_gutenberg/verify_extract.py` — extraction sanity for Gutenberg sources.
- Polish/drift checks: `pipeline_polish/verify_polish.py`, `detect_shift.py`, `detect_shift2.py`, `check_terms.py`, `index_units.py`, `spotcheck_pub.py`.
- Semantic checks: blind A/B evals (`pipeline/eval.py`, `pipeline_whale/eval_whale.py`, `pipeline_new/eval_new.py`, `pipeline_proust/eval_ab.py`), `pipeline_overhaul/verify.py`, and sample/full LLM audits. Record results in `docs/` or batch QA files.
- Counts/limits used as acceptance checks include paragraph and verse-line counts, CJK/length ratios, name/term consistency, quote-stack depth, and absence of residual English or model chatter.
- Known limitations: hardcoded paths and incomplete scope in some scanners; `qa_gate.py` expects gitignored `work/work_batch_20261124/{*_zh.json,canon.json}`; some builders print XML errors yet exit `0`; structural checks cannot establish semantic fidelity. Verify extraction, rebuild, and read back final EPUBs.
