// =====================================================================
// 表 7.3 —— 电池市场细分与 KPI 目标对比（Typst 表格重绘）
// 原图：figures/tab7.3.png（1379×1279 px）
// 左侧为市场细分，中间为 KPI 目标，右侧为四类技术路线与 KPI 预测的对比。
// 颜色：绿 (+) 达成、黄 (o) 接近、橙 (-) 未达成、白 n.a. 不适用。
// =====================================================================
#set page(width: 16.2cm, height: 15.03cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, fill: black, lang: "en")
#set par(justify: false, leading: 0.52em, spacing: 0.3em)

// 评价配色（取自原图）
#let c-green = rgb("#94d054")
#let c-yellow = rgb("#ede333")
#let c-orange = rgb("#f4b184")
#let c-white = white

// 对比单元格：sym 为空串时表示有色空白格
#let cc(sym, fill) = table.cell(fill: fill, align: center + horizon, inset: (x: 2pt, y: 2pt))[#text(weight: "regular")[#sym]]
// 文本单元格（左对齐）
#let lc(body) = table.cell(align: left + top, inset: (x: 4pt, y: 2.5pt))[#body]
// 普通对比符号单元格
#let plus = cc("(+)", c-green)
#let zero = cc("(o)", c-yellow)
#let minus = cc("(-)", c-orange)
#let na = cc("n.a.", c-white)
#let blankg = cc("", c-green)

// 带颜色的表头
#let hc(body) = table.cell(fill: white, align: left + top, inset: (x: 4pt, y: 3pt))[#body]

#table(
  columns: (4.53cm, 4.44cm, 1.54cm, 1.56cm, 1.63cm, 2.50cm),
  rows: (1.00cm, 0.92cm, 0.552cm, 0.552cm, 0.552cm, 0.893cm, 0.552cm, 0.893cm,
         0.552cm, 0.552cm, 0.564cm, 0.552cm, 0.881cm, 0.893cm, 0.893cm,
         0.893cm, 0.552cm, 0.552cm, 0.552cm, 0.552cm, 0.552cm, 0.564cm),
  stroke: 0.55pt + black,
  inset: (x: 4pt, y: 2.5pt),
  align: left + top,

  // 表头第 1 行
  table.cell(rowspan: 2)[市场细分、市场规模（2030）],
  table.cell(rowspan: 2)[KPI 目标],
  table.cell(colspan: 4)[与 KPI 预测对比],
  // 表头第 2 行
  hc[第 3 代 \ 锂离子],
  hc[第 4—5 代 \ 锂离子],
  hc[钠离子、\ 金属空气],
  hc[聚合物电解质 \ 固态电池],

  // ---------- Mobility: light-duty BEV 与中重型 BEV ----------
  table.cell(rowspan: 6)[出行：\ 轻型纯电（1,000—2,500 GWh/a）\ 与中重型纯电 \ （200 GWh/a）],
  lc[450 Wh/kg, 1.000 Wh/l], plus, plus, minus, minus,
  lc[1.000 W/kg, 2.200+ W/l], minus, na, na, na,
  lc[2,000 次（轻型）], plus, plus, plus, na,
  lc[6,000 次（中重型）], zero, plus, plus, na,
  lc[85 欧元/kWh（轻型）], zero, plus, minus, na,
  lc[150 欧元/kWh（中重型）], plus, plus, minus, na,

  // ---------- Mobility: light duty PHEV ----------
  table.cell(rowspan: 4)[出行：\ 轻型插混 \ （100—150 GWh/a）],
  lc[350 Wh/kg, 800 Wh/l], plus, plus, zero, plus,
  lc[1.750 W/kg, 3.850 W/l], minus, na, na, na,
  lc[>2,000 次], plus, plus, plus, na,
  lc[120 欧元/kWh], plus, plus, plus, na,

  // ---------- Mobility: Off-road mobile machinery 与电动船 ----------
  table.cell(rowspan: 3)[出行：\ 非道路移动机械#super[1] \ （30 GWh/a）及纯电/混动 \ 电动船电池（4 GWh/a）],
  lc[350 Wh/kg, 800 Wh/l \ （船用：1,000 Wh/l）], plus, plus, zero, plus,
  lc[>6,000 次 \ （船用：>10,000 次）], zero, minus, plus, na,
  lc[200 欧元/kWh \ （船用：电芯级 75 欧元）], plus, plus, plus, na,

  // ---------- Mobility: 电动飞机 ----------
  table.cell(rowspan: 3)[出行：纯电或混动 \ 电动飞机动力电池 \ （至多 5 GWh/a）],
  lc[450 Wh/kg（功率密度 n/a）], plus, plus, minus, minus,
  lc[>3,000 次], zero, minus, plus, na,
  lc[200—300 欧元/kWh], plus, plus, plus, na,

  // ---------- 固定式储能应用 ----------
  table.cell(rowspan: 4)[固定式储能应用],
  lc[>250 Wh/kg，>700 Wh/l], zero, plus, minus, plus,
  lc[>700 W/kg，>1,400 W/l], plus, na, na, na,
  lc[15,000 次], minus, minus, blankg, na,
  lc[模组级 70 欧元/kWh], blankg, zero, blankg, na,
)
