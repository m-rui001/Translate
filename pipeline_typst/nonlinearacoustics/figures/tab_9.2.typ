// =====================================================================
// 表 9.2 —— 不同应力/模式下的声弹性系数 ρ₀(dv²/dp)₀
// 原图：figures/tab_9.2.png（1095×538 px）
//   列：Stress、Mode、Propagation n、Polarization、ρ₀(dv²/dp)₀
// 纯 Typst 表格排版（无位图）。
// =====================================================================
#set page(width: 17cm, height: 8.4cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")

#table(
  columns: (2.0cm, 2.6cm, 2.4cm, 2.2cm, 7.6cm),
  stroke: none,
  align: (left + top, left + top, left + top, left + top, left + top),
  inset: (x: 5pt, y: 4pt),
  table.header(
    [应力], [模式], [传播方向 #strong[n]], [偏振], [ρ₀(dv²/dp)₀],
  ),
  table.hline(stroke: 1pt),
  [静水压], [纵向], [任意], [$parallel bold(n)$], [$- (5 - 3 nu)/(1 + nu) - 1/(3K) (c_(111) + 2 c_(112))$],
  table.hline(stroke: 0.5pt),
  [静水压], [横向], [任意], [$perp bold(n)$], [$- (3(1 - nu))/(1 + nu) - 1/(3K) (c_(144) + 2 c_(166))$],
  table.hline(stroke: 0.5pt),
  [单轴], [纵向], [$parallel$ 应力], [$parallel bold(n)$], [$- 1 - (4(1 - nu))/((1 + nu)(1 - 2 nu)) - 1/E (c_(111) - 2 nu c_(112))$],
  table.hline(stroke: 0.5pt),
  [单轴], [纵向], [$perp$ 应力], [$parallel bold(n)$], [$(4 nu (1 - nu))/((1 + nu)(1 - 2 nu)) + 1/E [nu c_(111) - (1 - nu) c_(112)]$],
  table.hline(stroke: 0.5pt),
  [单轴], [横向], [$parallel$ 应力], [$perp bold(n)$], [$- 2/(2 + nu) + 1/E [nu c_(144) - (1 - nu) c_(166)]$],
  table.hline(stroke: 0.5pt),
  [单轴], [横向], [$perp$ 应力], [$parallel$ 应力], [$- (1 - nu)/(1 + nu) + 1/E [nu c_(144) - (1 - nu) c_(166)]$],
  table.hline(stroke: 0.5pt),
  [单轴], [横向], [$perp$ 应力], [$perp$ 应力], [$(2 nu)/(1 + nu) - 1/E (c_(144) - 2 nu c_(166))$],
  table.hline(stroke: 1pt),
)
