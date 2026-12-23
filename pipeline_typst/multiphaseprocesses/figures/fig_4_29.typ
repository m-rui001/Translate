// =====================================================================
// 图 4.29 —— 不同溶剂/助溶剂体系中两相催化反应的文献汇总表（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_29.png（956×1496 px）
//
// 表格结构：第 1 列为 7 个底物（橙色），其余 6 列为溶剂体系（蓝色表头）；
// 有文献报道的单元格按“底物-溶剂”组合填充由浅到深的绿色（#E4F0DB、
// #CEE4BA、#B7DB9E、#89C763），并列出反应物名称（粗体）与文献出处（小字）。
// 坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 956 : 1496，宽 14 cm
#let W = 956
#let H = 1496
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 颜色与表格几何（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#221F20")
#let c-orange = rgb("#FDBD29") // 底物列
#let c-blue   = rgb("#18AEE4") // 溶剂表头行
#let c-l1 = rgb("#E4F0DB")     // 最浅绿
#let c-l2 = rgb("#CEE4BA")
#let c-l3 = rgb("#B7DB9E")
#let c-l4 = rgb("#89C763")     // 最深绿

// 列边界与行边界（原图像素）
#let xs = (12, 146, 279, 411, 544, 677, 809, 941)
#let ys = (12, 177, 419, 580, 743, 906, 1069, 1235, 1482)

// 行高与列宽
#let col-w(i) = xs.at(i + 1) - xs.at(i)
#let row-h(r) = ys.at(r + 1) - ys.at(r)
#let col-cx(i) = (xs.at(i) + xs.at(i + 1)) / 2
#let row-cy(r) = (ys.at(r) + ys.at(r + 1)) / 2

// 单元格内的文字行：(类型, 文本, 字号覆盖)
#let b(s, sz: 10.4pt) = ("b", s, sz)
#let m(s, sz: 9.8pt) = ("m", s, sz)
#let r(s, n: 1) = ("r", s, 3.9pt, n)

// 一个单元格：底色 + 自上而下排布的文字行
//   shade 为 none 表示空白格；条目为 (类型, 文本, 字号[, 行数])
#let cell-text(r, c, entries) = {
  let cx = col-cx(c)
  let y = ys.at(r) + 8
  let w = (col-w(c) - 6) * u * 1cm
  for e in entries {
    let kind = e.at(0)
    let body = e.at(1)
    let size = e.at(2)
    let nl = if kind == "r" { e.at(3) } else { 1 }
    let weight = if kind == "b" or kind == "m" { "bold" } else { "regular" }
    let style = if kind == "b" or kind == "m" { "normal" } else { "normal" }
    // 文字宽度限制在单元格内并居中；顶端对齐
    draw.content(P(cx, y), anchor: "north",
      box(width: w, align(center, text(size: size, weight: weight, style: style, fill: c-ink, body))))
    // 行推进：粗体物质名 18 px，次标题 17 px，文献小字 12 px × 行数
    y += if kind == "b" { 18 } else if kind == "m" { 17 } else { 11.6 * nl + 1 }
  }
}

// 表格数据：每行为 (底物名称, 6 个单元格)
//   单元格为 none（空白）或 (底色, 文字行数组)
#let data = (
  ("Reactants", (
    ("#B7DB9E", (
      ("b", "1-Butanol", 6.0pt),
      ("r", "(Behr et al. 2008; Gaide et", 3.9pt, 1),
      ("r", "al. 2016c)", 3.9pt, 1),
      ("b", "Polyethylene", 6.0pt),
      ("b", "glycol 1000", 6.0pt),
      ("r", "(Behr and Miao 2005)", 3.9pt, 1),
      ("b", "Acetonitril", 6.0pt),
      ("b", "N-Methyl", 6.0pt),
      ("b", "pyrrolidone", 6.0pt),
      ("b", "Ethanol", 6.0pt),
      ("r", "(Behr et al. 2013a)", 3.9pt, 1),
      ("b", "Triethylamine", 6.0pt),
      ("r", "(Bergbreiter et al. 2003)", 3.9pt, 1),
    )),
    ("#B7DB9E", (
      ("b", "1,4-Dioxane", 6.0pt),
      ("b", "Tetrahydrofuran", 6.0pt),
      ("r", "(Behr and Fängewich 2003)", 3.9pt, 1),
      ("b", "Toluene", 6.0pt),
      ("r", "(Behr and Miao 2004)", 3.9pt, 1),
      ("b", "Methanol", 6.0pt),
      ("r", "(Behr et al. 2012)", 3.9pt, 1),
    )),
    none,
    ("#B7DB9E", (
      ("b", "1,4-Dioxane", 6.0pt),
      ("r", "(Behr et al. 2014b; Behr et", 3.9pt, 1),
      ("r", "al. 2012)", 3.9pt, 1),
      ("b", "1,4-Dioxane,", 6.0pt),
      ("b", "Tetrahydrofuran,", 6.0pt),
      ("b", "Ethanol, Anisole,", 6.0pt),
      ("b", "Toluene", 6.0pt),
      ("r", "(Behr and Fängewich 2003)", 3.9pt, 1),
    )),
    none,
    none,
  )),
  ("1-Hexanol", (
    ("#E4F0DB", (
      ("b", "Methanol", 6.0pt),
      ("r", "(Behr et al. 2011)", 3.9pt, 1),
    )),
    none,
    none,
    none,
    none,
    none,
  )),
  ("Cyclohexane", (
    none,
    none,
    none,
    ("#B7DB9E", (
      ("b", "Toluene", 6.0pt),
      ("r", "(Behr and Toslu 1999;", 3.9pt, 1),
      ("r", "Huang et al. 2015)", 3.9pt, 1),
      ("b", "Ethyle Acetate", 6.0pt),
      ("r", "(Huang et al. 2015)", 3.9pt, 1),
    )),
    ("#E4F0DB", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Chiba et al. 2002)", 3.9pt, 1),
    )),
    ("#B7DB9E", (
      ("b", "Dimethylacetamide", 6.0pt),
      ("r", "(Chiba et al. 2002; Kim et", 3.9pt, 1),
      ("r", "al. 2008c; Kim et al.", 3.9pt, 1),
      ("r", "2008a)", 3.9pt, 1),
    )),
  )),
  ("Methyl cyclohexane", (
    none,
    none,
    none,
    none,
    none,
    ("#B7DB9E", (
      ("b", "Dimethylacetamide", 6.0pt),
      ("r", "(Chiba et al. 2002; Kim et", 3.9pt, 1),
      ("r", "al. 2008c; Kim et al.", 3.9pt, 1),
      ("r", "2008a)", 3.9pt, 1),
    )),
  )),
  ("n-heptane", (
    ("#CEE4BA", (
      ("b", "Ethanol", 6.0pt),
      ("r", "(Bergbreiter et al. 1998;", 3.9pt, 1),
      ("r", "Bergbreiter et al. 2000)", 3.9pt, 1),
    )),
    ("#B7DB9E", (
      ("b", "Toluene", 6.0pt),
      ("r", "(Huang et al. 2008)", 3.9pt, 1),
      ("b", "1,4-Dioxane", 6.0pt),
      ("r", "(Yang et al. 2007)", 3.9pt, 1),
      ("m", "Reactants", 6.0pt),
      ("r", "(Lu et al. 2006)", 3.9pt, 1),
      ("b", "*monoalkylether", 6.0pt),
    )),
    none,
    ("#E4F0DB", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Tijani and El Ali 2006)", 3.9pt, 1),
    )),
    none,
    ("#89C763", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Behr et al. 2010a;", 3.9pt, 1),
      ("r", "Mizugaki et al. 2002;", 3.9pt, 1),
      ("r", "Bergbreiter et al. 2003;", 3.9pt, 1),
      ("r", "Behr et al. 2010c; Behr", 3.9pt, 1),
      ("r", "and Färber 2015; Färber", 3.9pt, 1),
      ("r", "et al. 2016)", 3.9pt, 1),
    )),
  )),
  ("n-decane", (
    none,
    none,
    ("#89C763", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Vorholt et al. 2013; Behr et", 3.9pt, 1),
      ("r", "al. 2014a; Vorholt et al.", 3.9pt, 1),
      ("r", "2017; Behr et al. 2013b;", 3.9pt, 1),
      ("r", "Gaide et al. 2016a; Gaide et", 3.9pt, 1),
      ("r", "al. 2016b; Lemberg and", 3.9pt, 1),
      ("r", "Sadowski 2016; Benski et", 3.9pt, 1),
      ("r", "al. 2017; Behr et al. 2012)", 3.9pt, 1),
    )),
    ("#CEE4BA", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Schäfer et al. 2012; Ternel", 3.9pt, 1),
      ("r", "et al. 2013)", 3.9pt, 1),
    )),
    none,
    ("#89C763", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Brunsch and Behr 2013;", 3.9pt, 1),
      ("r", "Dreimann et al. 2016a;", 3.9pt, 1),
      ("r", "Zagajewski et al. 2014b;", 3.9pt, 1),
      ("r", "Zagajewski et al. 2016;", 3.9pt, 1),
      ("r", "Dreimann et al. 2017;", 3.9pt, 1),
      ("r", "Dreimann et al. 2016b;", 3.9pt, 1),
      ("r", "Zagajewski et al. 2014a;", 3.9pt, 1),
      ("r", "Behr et al. 2008; Sharma", 3.9pt, 1),
      ("r", "et al. 2014; Schäfer et al.", 3.9pt, 1),
      ("r", "2012)", 3.9pt, 1),
    )),
  )),
  ("n-dodecane", (
    none,
    none,
    ("#B7DB9E", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Gaide et al. 2016a;", 3.9pt, 1),
      ("r", "Lemberg and Sadowski", 3.9pt, 1),
      ("r", "2016; Benski et al.", 3.9pt, 1),
      ("r", "2017)", 3.9pt, 1),
    )),
    ("#B7DB9E", (
      ("b", "1, 4-dioxane", 6.0pt),
      ("r", "(Shaharun et al. 2010)", 3.9pt, 1),
      ("b", "1, 4-dioxane,", 6.0pt),
      ("b", "Pyrrolidones", 6.0pt),
      ("b", "(N-methyl, ethyl,", 6.0pt),
      ("b", "octyl),", 6.0pt),
      ("b", "Ethyl-lactate,", 6.0pt),
      ("b", "Butyl-lactate,", 6.0pt),
      ("b", "p-Xylene", 6.0pt),
      ("r", "(Behr and Roll 2005a; Behr", 3.9pt, 1),
      ("r", "et al. 2005b; Behr et al.", 3.9pt, 1),
      ("r", "2005a)", 3.9pt, 1),
      ("b", "+ other carbonates", 6.0pt),
    )),
    none,
    ("#E4F0DB", (
      ("m", "Reactants", 6.0pt),
      ("r", "(Ternel et al. 2013)", 3.9pt, 1),
    )),
  )),
)

#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (14cm, -H * u * 1cm), fill: white, stroke: none)

  // ============ 1. 单元格底色 ============
  // 底物列（第 0 列，表头格除外）与表头行（第 0 行，第 1–6 列）分别填橙、蓝
  draw.rect(P(xs.at(0), ys.at(1)), P(xs.at(1), ys.at(8)), fill: c-orange, stroke: none)
  draw.rect(P(xs.at(1), ys.at(0)), P(xs.at(7), ys.at(1)), fill: c-blue, stroke: none)
  // 数据区：有内容的格子按给定绿色填充
  for (ri, row) in data.enumerate() {
    let cells = row.at(1)
    for (ci, cell) in cells.enumerate() {
      if cell != none {
        draw.rect(P(xs.at(ci + 1), ys.at(ri + 1)), P(xs.at(ci + 2), ys.at(ri + 2)),
          fill: rgb(cell.at(0)), stroke: none)
      }
    }
  }

  // ============ 2. 网格线 ============
  // 内部横线（行 1–7 的下边界）与竖线（列 1–6）为细线
  let grid-stroke = stroke(paint: c-ink, thickness: 0.55pt)
  for r in range(1, 8) {
    draw.line(P(xs.at(0), ys.at(r)), P(xs.at(7), ys.at(r)), stroke: grid-stroke)
  }
  for c in range(1, 7) {
    draw.line(P(xs.at(c), ys.at(0)), P(xs.at(c), ys.at(8)), stroke: grid-stroke)
  }
  // 外框：圆角矩形粗线
  draw.rect(P(xs.at(0), ys.at(0)), P(xs.at(7), ys.at(8)), radius: 14 * u,
    stroke: stroke(paint: c-ink, thickness: 1.6pt))

  // ============ 3. 表头文字（蓝色行，白色粗体、居中）============
  let head = (
    (1, ("Water",)),
    (2, ("Ethylene glycol /", "Polyethylene", "glycol")),
    (3, ("Methanol",)),
    (4, ("Propylene", "Carbonate")),
    (5, ("Nitroalkanes", "(C1+C2)")),
    (6, ("Dimethyl", "formamide")),
  )
  for (c, lines) in head {
    let n = lines.len()
    for (i, line) in lines.enumerate() {
      draw.content(P(col-cx(c), row-cy(0) - 9 + (i - (n - 1) / 2) * 19), anchor: "center",
        text(size: 6.6pt, weight: "bold", fill: c-ink, line))
    }
  }

  // ============ 4. 底物列文字（橙色列，黑色粗体、居中）============
  for (ri, row) in data.enumerate() {
    let label = row.at(0)
    let n = 1
    draw.content(P(col-cx(0), row-cy(ri + 1)), anchor: "center",
      text(size: 5.4pt, weight: "bold", fill: c-ink, label))
  }

  // ============ 5. 数据格文字 ============
  for (ri, row) in data.enumerate() {
    let cells = row.at(1)
    for (ci, cell) in cells.enumerate() {
      if cell != none {
        cell-text(ri + 1, ci + 1, cell.at(1))
      }
    }
  }
})
