# Typst 排版大规模抽查与修复（2026-12-23）

## 范围

- 抽查 **36 本**书的封面、目录、随机内页、图表页、公式页（3 个 subagent，共约 200+ 页视觉检查）。
- 对全部 188 本 Typst 书的 `figures/*.png` 做了空白/低分辨率扫描。
- 对抽查 PDF 做了文本溢出、页边界裁切、TeX/占位符残留扫描。

## 本轮修复

### 空白/低清/裁错位 Figure（系统性问题）

- **multiphaseprocesses**：修复 7 张空白图（2.8、3.73、3.74、4.103、4.35、4.4、4.43）；Figure 5.3 原为 373×70 旋转裁切条，改为从原书 409 页高分辨率正确方向重裁；为全书 312 条图注补上「图 X.Y：」编号。
- **humangenome**：修复 12 张纯白图（1.22、2.43、2.62、2.65、2.66、2.81、2.86、2.88、2.97、2.107、2.108）——全部从原书章节 PDF 重新裁取高分辨率原图。
- **thermochem**：图 8.2.6 四张纯白临界点照片替换为高分辨率四联原图；图注左对齐；删除重复「图 13.2.14」引用。
- **aerospaceshm**：修复纯白图 3.59、4.2（从原书 PDF 重新提取，并调整宽度避免图片过大/过小）。
- **causalinference**：表 17.1 原为纯白位图，改为 Typst 三行数据表（类型 1/2/3，T^a=0 与 T^a=1）。

### 视觉抽查发现并修复

- **globalgovernance**：图/表题注多出字面方括号 `[图 …]`，且逐行居中；已修复。
- **postwararchitecture**：分卷页重复显示小号「第一部分」；已删。
- **spa**：表 1 跨页后缺表头；改为不可断页块。
- **cellmolecular**：表 14.3 列宽挤压/数值碰撞、表题跨页、p52 近空白；已重排并合并标题。
- **bandit**：图 26.1 重复出现且底栏被裁、图 26.2 轴标签被裁、p364 分卷页页眉错误、公式编号重复；已修图、页眉和编号。
- **zkproofs**：图 4.8–4.12 英文位图裁切/残留，改为 CeTZ 重绘图并中文化。
- **particleaccelerators**：表 8.22 位图顶部夹带英文图注残条；已裁掉并重排。
- **powerofmusic**：p100 近空白（只剩两行）；收紧局部分节间距后消除。
- **peerlearning**：表 4.10 编号被 Typst 浮点化渲染成 4.1；改为字符串编号。
- **bayesiancognition**：封面作者行折成 `Joshua B. / Tenenbaum 编`；加宽作者区。
- **patientsafety**：图 27.1 低清改为 CeTZ 中文重绘；图 27.2 底部标签被裁已补。
- **animalbioacoustics**：图 10.11 过大改小；32 条被截断的图注从原书 HTML 补全。
- **althistdh / socialaffectiveneuroscience / mhealthanthropology / plastonconcept / feedbacksystems / datamanagement / streetfightingmath / globalgovernance**：标题孤字、题注逐行居中、表头孤字、图过小、重复段落、章首大字缩进等已修复。
- **isotopeseconomicgeology**：图 16/17 图注补句号。

## 仍然存在（源内容依赖，未臆改）

- **cryptobook**：约 221 个空练习环境、附录 C/D 为「待写」占位，导致部分近空白页。
- **particleaccelerators**：表 8.22 后遗留一行 `(b) ZGS 单元的 Betatron 功能。`，疑似原文缺多面板图。
- **isotopeseconomicgeology**：p50 七列表格在竖版下过挤；p250 两幅大图连续导致半页空白。
- **animalbioacoustics**：另有少量图注末尾缺句号，可能仍为截断，尚未逐条核对。
- 部分保留原书位图的图内英文标签仍为英文；图注已为中文。

## 通用教训（已写入 `skills/typst-book-zh/SKILL.md`）

1. **提取位图必须检查旋转与裁剪完整性**：`pymupdf` 对旋转图的普通 clip 可能只裁到一条；图 5.3 原产物仅 373×70。先看原页，确认图框方向，再按完整图框重裁。
2. **空白图要有量化检测**：对 `figures/*.png` 统计非白色像素比例，纯白/几乎纯白立即报警；全项目扫描比逐页目检更快发现成批故障。
3. **分辨率门槛**：图像素宽 < 400 或显示折算 < 120 dpi 必须复查；能从原 PDF 高 dpi 重裁就不要放大低清图，按需 CeTZ/Typst 矢量重绘。
4. **题注统一左对齐并带编号**：图注/表注置于 88% 固定块内左对齐；不要让多行题注逐行居中；图号前缀由模板统一生成，避免漏号和手写重复。
5. **专业包优先但避免迁移风险**：化学 `typsium`/`chemformula`、图 `cetz`/`cetz-plot`/`fletcher`/`lilaq`、代码 `codly`、表格 `tablem`/`keisen`、文献 `gb7714-bilingual` 等；已有稳定宏的书不必仅为换包重排，新图表优先查 Universe 包。
6. **自动排版的浮点陷阱**：`4.10` 作为数字传入编号会变成 `4.1`；图/表编号一律用字符串。
