// =====================================================================
// 表 9.3 —— 多种材料的 ρ₀(dvₗ²/dp)₀ 与 ρ₀(dvₜ²/dp)₀ 数据
// 原图：figures/tab_9.3.png（663×906 px）
//   来源：Johnson et al. (1994)；带 * 数据由 Winkler and Liu (1996) 计算
// 纯 Typst 表格排版（无位图）。
// =====================================================================
#set page(width: 12cm, height: 16.4cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en")

#table(
  columns: (7.2cm, 2.8cm, 2.8cm),
  stroke: none,
  align: (left, center, center),
  inset: (x: 5pt, y: 5pt),
  table.header(
    [材料], [ρ₀(dvₗ²/dp)₀], [ρ₀(dvₜ²/dp)₀],
  ),
  table.hline(stroke: 1pt),
  [派热克斯玻璃], [−8.6], [−2.84],
  table.hline(stroke: 0.5pt),
  [熔融石英], [−4.32], [−1.42],
  table.hline(stroke: 0.5pt),
  [镍钢], [2.84], [1.55],
  table.hline(stroke: 0.5pt),
  [钼], [3.48], [1.05],
  table.hline(stroke: 0.5pt),
  [氧化铝], [4.46], [1.12],
  table.hline(stroke: 0.5pt),
  [钨], [4.58], [0.70],
  table.hline(stroke: 0.5pt),
  [水], [5.0], [0],
  table.hline(stroke: 0.5pt),
  [铌], [6.18], [0.29],
  table.hline(stroke: 0.5pt),
  [金], [6.4], [0.90],
  table.hline(stroke: 0.5pt),
  [镁], [6.89], [1.47],
  table.hline(stroke: 0.5pt),
  [钢（Hecla）], [7.45], [1.46],
  table.hline(stroke: 0.5pt),
  [苯], [9.0], [0],
  table.hline(stroke: 0.5pt),
  [阿姆科铁], [9.3], [5.7],
  table.hline(stroke: 0.5pt),
  [有机玻璃\*], [10.3], [1.6],
  table.hline(stroke: 0.5pt),
  [聚苯乙烯], [11.6], [1.57],
  table.hline(stroke: 0.5pt),
  [铝], [12.4], [2.92],
  table.hline(stroke: 0.5pt),
  [PMMA], [15.0], [3.0],
  table.hline(stroke: 0.5pt),
  [胶结玻璃珠\*], [288], [84],
  table.hline(stroke: 0.5pt),
  [贝里亚砂岩（A）\*], [1628], [956],
  table.hline(stroke: 1pt),
)
#v(6pt)
数据据 Johnson 等（1994）文献汇编；带星号者由 Winkler 与 Liu（1996）报告的模量计算得到。
