// =====================================================================
// 表 2.1 —— (a) 蛋白质与 (b) 氨基酸的 Δ(B/A)/χ 与比浓度
// 原图：figures/tab_2.1.png（1095×2132 px）
//   (a) Proteins：Δ(B/A)/χ (cm³/g)、Specific concentration (mg/cm³)、Molecular weight (kD)
//   (b) Amino acids：Δ(B/A)/χ、Specific concentration
//   脚注 a Human；b 16/subunit；After Tables I and II by Sarvazyan et al. (1990)
// 纯 Typst 表格排版（无位图）。
// =====================================================================
#set page(width: 17cm, height: 33cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")

#let hline = table.hline(stroke: 0.6pt + luma(80))

#[(a)]
#table(
  columns: (5.2cm, 3.6cm, 4.2cm, 3.2cm),
  stroke: none,
  align: (left, center, center, center),
  inset: (x: 4pt, y: 4pt),
  table.header(
    [蛋白质], [Δ(B/A)/χ \ cm³/g], [比浓度 mg/cm³], [分子量 kDa],
  ),
  table.hline(stroke: 1pt),
  [胶原蛋白], [4.3 ± 1.0], [4], [130],
  hline,
  [兔血清白蛋白], [4.1 ± 0.3], [25–70], [64#super[a]],
  hline,
  [核糖核酸酶], [3.7 ± 0.3], [30], [14],
  hline,
  [血红蛋白], [3.6 ± 0.3], [25–50], [64#super[b]],
  hline,
  [溶菌酶], [3.3 ± 0.3], [35], [14],
  hline,
  [肌红蛋白], [2.8 ± 0.3], [35], [17],
  table.hline(stroke: 1pt),
)
#v(3pt)
#super[a] Human. #h(6pt) #super[b] 16/subunit

#v(10pt)
#[(b)]
#table(
  columns: (5.2cm, 3.6cm, 4.2cm),
  stroke: none,
  align: (left, center, center),
  inset: (x: 4pt, y: 4pt),
  table.header(
    [氨基酸], [Δ(B/A)/χ \ cm³/g], [比浓度 mg/cm³],
  ),
  table.hline(stroke: 1pt),
  [甘氨酸], [6.4 ± 0.3], [10–50],
  hline,
  [谷氨酰胺], [5.0 ± 0.4], [25],
  hline,
  [组氨酸], [4.6 ± 0.4], [10–25],
  hline,
  [丙氨酸], [3.0 ± 0.3], [50],
  hline,
  [苯丙氨酸], [2.4 ± 0.6], [10–15],
  hline,
  [缬氨酸], [2.0 ± 0.2], [50],
  hline,
  [脯氨酸], [1.6 ± 0.2], [50],
  hline,
  [正缬氨酸], [1.5 ± 0.2], [50],
  hline,
  [异亮氨酸], [1.4 ± 0.3], [15–35],
  hline,
  [亮氨酸], [0.4 ± 0.2], [20],
  table.hline(stroke: 1pt),
)
#v(6pt)
据 Sarvazyan 等（1990）表 I、II
