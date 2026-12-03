# 坟头草译 · 文学翻译流水线

把公版外文长篇小说、诗集与短篇集，经「抽取 → 分单元翻译 → 术语统一 → 文风校订 → 组装 → 质检」流水线译成中文，产出 EPUB。

## 仓库内容

```
README.md  LICENSE  MEMORY.md      # 说明、许可、工程日志
pipeline*/                        # 代码（见下）
out/                              # 成品 EPUB
docs/                             # 逐轮修复/审读记录、作业准则、流程复盘
books/  work/                     # 源书与中间产物（不入库，本地保留）
```

- `pipeline*/`：各阶段代码。`pipeline` 为主流水线（抽取、翻译、术语表、引号与体例修复、组装），`pipeline_new`/`pipeline_build`/`pipeline_overhaul` 为换代与整书重建，`pipeline_fix`/`pipeline_polish` 为定向校订，`pipeline_pub`/`pipeline_gutenberg`/`pipeline_private`/`pipeline_proust`/`pipeline_whale` 为具体书系的工作流。
- `out/`：成品 EPUB（长篇 40 余种、短篇集 50 余种，含邓萨尼、布莱克伍德、坡、比尔斯诸家的分册选译）。
- `MEMORY.md`：工程日志（决策、失败模式、验收数字）。`docs/`：`REPAIR_2026-*.md` 逐轮修复记录、`REVIEW_2026-*.md` 逐册审读、`POLISH_BRIEF`/`POLISH_LEDGER` 校订准则与进度、`API_STATUS.md` 模型通道实测状态、`experience.md`/`PIPELINE_REVIEW.md` 流程复盘。

## 流水线要点

1. **抽取**：从 EPUB/PDF/TXT 还原章节与段落，保留原文分段。
2. **分单元翻译**：按段/场景切块，逐块请求并缓存；对空译、段数不符、回退英文的块自动重试或换模型。
3. **术语与专名**：抽取人名/地名候选，按上下文判定异写是否同一实体，统一译名。
4. **文风校订**：清除北方口语、网络语与机械四字格；只做最小改动，段数与长度变动设阈值。
5. **组装与质检**：EPUB3 结构、目录、版权页、引号与省略号体例检查；成品统一放在 `out/`。

## 运行

- Python 3.13，第三方依赖以各 `pipeline*/` 目录中的 `import` 为准（主要为 `requests`）。
- 模型通道全部走环境变量，仓库内不保存密钥：
  - `FREEAI_BASE` / `FREEAI_KEY`：本地 OpenAI 兼容网关（默认 `http://127.0.0.1:8317`）。
  - `CSSM_KEY`：cssmapi 兼容端点（如使用）。
  - `MODELS_JSON`：本机模型清单路径（默认 `models.json`）。
- 各工作流脚本多为一次性工具，书名与分片按当时的批次写死；中间产物统一在 `work/`（原 `work_*/`、`scratch/`、`_bak/` 等已归入），源书在 `books/`，复用时需按新目录调整。

## 质量与局限

机器翻译为主，辅以规则校验与抽样校订。已尽量统一术语、体例与分段，但不保证译文准确、完整或符合出版标准；不要把本仓库的译本当作可靠引用来源。

## 版权

- 代码与文档：MIT，见 `LICENSE`。
- 译文：原作若仍在版权保护期内，译文属于衍生作品，权利归原作者与出版方；本仓库仅作研究与备份，不主张译文版权。权利人可提交下架请求。
- 历史原文 PDF/EPUB/FB2 等源书文件不纳入仓库，本地放在 `books/`。2026-11-17新增批次在 `pipeline_batch_20261117/` 保存所选公版短篇的原文、译文、采集HTML及埃格顿原刊8页扫描，以便复核和重建；其他历史工作目录仍未纳入版本管理。

## 成品

`out/` 内 96 本 EPUB，文件名格式为「书名（坟头草译）.epub」。

2026-11-25：全库「通读 → 严肃文学批评 → 逐段润色」一轮，四十余册修订。主要收获不在句子，
而在**工程**——分片作业造成的专名分裂（《德伯家的苔丝》把 Durbeyfield 与 d'Urberville
译成同名，《荒凉山庄》把 Bagnet 与 Bucket 并成一个姓，《追忆似水年华》七卷分成两套译名），
以及法语式破折号对白与双引号体在全库并存。均已收口，判例见 `MEMORY.md`，
作业准则见 `POLISH_BRIEF_2026-11-25.md`，逐册进度见 `POLISH_LEDGER.md`。

2026-11-17：原文抽查6部作品41段，修复《茵梦湖》3处及《黑暗的心》1处词义/数量错误，另修《双城记》《庭长夫人》11处引号问题。详见 `QUALITY_AUDIT_2026-11-17.md`、`VALIDATION_2026-11-17.md`。

新增《风与雾：邓萨尼短篇三则（选译）》及《无歌之国：邓萨尼短篇七则（选译）》。构建：`python pipeline_batch_20261117/build.py` 和 `python pipeline_batch_20261117/build.py --second`。来源与译介检索限制见该目录的QA文档；核验：`python pipeline_batch_20261117/verify_delivery.py`。额外比较旧书修复前后的精确差异可加 `--with-local-backups`，仅此选项需要本地备份。

另新增埃格顿完整短篇《一部失落的杰作》，英语原刊8页、50段。构建：`python pipeline_batch_20261117/build.py --egerton`。原刊转录和扫描、对齐全文及校正说明均保存在该目录，详见 `EGERTON_QA.md`。

2026-11-18 对照原文复校《一部失落的杰作》全文，收录旧会话润色过的两册邓萨尼选译，并发布已经译成的《081次列车：施沃布短篇三则》。施沃布三篇的底本链接、译文和校读记录见 `pipeline_batch_20261117/sources_schwob/`，运行 `python -X utf8 pipeline_batch_20261117/build_schwob.py` 可重建并核对正文。
