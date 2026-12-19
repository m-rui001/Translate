// ============================================================
//  前置部分：译者说明、献词、致谢、作者简介、版权
// ============================================================

#heading(level: 1, numbering: none)[译者说明]

本书依据 Randall C. O'Reilly、Yuko Munakata、Michael J. Frank、Thomas E. Hazy 及贡献者所著的 _Computational Cognitive Neuroscience_（第五版，2024）的 GitHub 源文件（`compcogneuro/book`）译出。原书以 CC BY 4.0 许可协议发布，配套模拟以 BSD 3-Clause 许可发布。

翻译遵循以下原则：

- 正文按原书结构逐章全译，保留全部章节、附录、脚注、图注、表格、公式与参考文献；公式一律以 Typst 数学排版，变量与符号尽量与原书保持一致。
- 术语首次出现时附英文原文，之后沿用统一译名；书末附《术语对照表》供检索。部分原文括注（如模拟名称、软件参数名、缩写）保持英文，以便对照原书与 #link("https://compcogneuro.org/simulations")[CCN Sims] 中的模拟。
- 插图取自原书 `figures/` 目录，图注全部译为中文。原书参考文献由 `references.bib` 自动生成，采用 IEEE 样式；正文引用保留原作者—年份键。
- 原书个别章节编号存在跨版次引用不一致之处（例如引言中提到“第 8 章（记忆）”而第五版记忆实为第 7 章），译文按第五版实际章节顺序校正。
- 原文中明显的排印笔误（如变量下标、公式漏项、拼写错误）在不影响理解的前提下径直修正，不再出注。

限于译者水平，译文难免疏漏，敬请读者指正。

#heading(level: 1, numbering: none)[献词]

#align(center)[
  #v(18mm)
  #text(size: 12pt, fill: luma(45))[谨献给我们的家人。]
]

#heading(level: 1, numbering: none)[致谢]

感谢多年来帮助改进这本教科书的众多学生，也感谢我们家人的支持与理解。感谢 Kai O'Reilly 开发 #link("https://www.cogentcore.org/core/")[Cogent Core]，它支持了与本书配套的模拟和网站。

#heading(level: 1, numbering: none)[作者简介]

*Randall C. O'Reilly* 是 Astera 研究所 Obelisk 实验室的科学家，加州大学戴维斯分校神经科学中心心理学与计算机科学兼职教授。#link("https://ccnlab.org/people/oreilly")[https://ccnlab.org/people/oreilly]

*Yuko Munakata* 是加州大学戴维斯分校心智与脑中心心理学教授，科罗拉多大学博尔德分校研究附属人员。#link("https://psychology.ucdavis.edu/people/yuko-munakata")[https://psychology.ucdavis.edu/people/yuko-munakata]

*Michael J. Frank* 是布朗大学 Edgar L. Marston 认知与心理科学教授、Carney 计算脑科学中心主任。#link("https://ski.clps.brown.edu/")[https://ski.clps.brown.edu/]

*Thomas E. Hazy* 是 Astera 研究所 Obelisk 实验室的研究科学家。

还有许多其他人也为本文做出了贡献。

#heading(level: 1, numbering: none)[版权信息]

这是一本开源教科书，可在 #link("https://compcogneuro.org/book")[https://compcogneuro.org/book] 访问，并托管于 #link("https://github.com/compcogneuro/book")[https://github.com/compcogneuro/book]。这是本书的第五版。

用于探索本书所述模型的动手模拟可在 #link("https://compcogneuro.org/simulations")[https://compcogneuro.org/simulations] 获取，并托管于 #link("https://github.com/compcogneuro/sims")[https://github.com/compcogneuro/sims]。

Copyright © 2024 Randall C. O'Reilly, Yuko Munakata, Michael J. Frank, Thomas E. Hazy, and Contributors

保留所有权利。本书以 #link("https://github.com/compcogneuro/book/blob/main/LICENSE")[CC-BY-4.0] 许可发布；模拟以 #link("https://github.com/compcogneuro/sims/blob/main/LICENSE")[BSD 3-Clause] 许可发布。
