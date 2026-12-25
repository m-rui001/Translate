// =====================================================================
// 图 7.2 —— 热塑性聚合物的杨氏模量—断裂伸长率平衡图（Ashby 图）
// 原图：figures/fig7.2.jpg（778×596）
// 结构：双对数坐标；灰色热塑性弹性体区、绿色半结晶区、蓝色半结晶
//       复合材料区、粉色无定形区，并附两列图例与数据点标记。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 596
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let c-axis = rgb("#222222")
// 对数坐标：x ∈ [10^0, 10^4.4] → 8..654；y ∈ [10^0, 10^3.26] → 548..16
#let fx(v) = 8 + calc.log(v, base: 10) / 4.4 * 646
#let fy(v) = 548 - calc.log(v, base: 10) / 3.26 * 532

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绘图区边框
  rect(8, 16, 654, 548, fill: white, stroke: st(c-axis, 1.0pt))
  // x 轴对数刻度 10^0..10^4
  let xl = ([$10^0$], [$10^1$], [$10^2$], [$10^3$], [$10^4$])
  for (i, v) in (1, 10, 100, 1000, 10000).enumerate() {
    let x = fx(v)
    ln((x, 548), (x, 558), stroke: st(c-axis, 1.0pt))
    txt(x, 576, xl.at(i), size: 9pt)
  }
  // y 轴对数刻度 10^0..10^3
  let yl = ([$10^0$], [$10^1$], [$10^2$], [$10^3$])
  for (i, v) in (1, 10, 100, 1000).enumerate() {
    let y = fy(v)
    ln((8, y), (-2, y), stroke: st(c-axis, 1.0pt))
    txt(-4, y, yl.at(i), size: 9pt, anchor: "east")
  }
  // 轴标题
  txt(331, 592, [杨氏模量（MPa）], size: 11pt, fill: black, weight: "bold")
  draw.content(P(17, 282), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt, fill: black, weight: "bold")[断裂伸长率（%）]))

  // ---- 彩色区域 ----
  ell(68, 90, 62, 38, fill: rgb("#bfbfbf"), stroke: none)
  ell(500, 268, 66, 232, ang: 16deg, fill: rgb("#a6e2a6"), stroke: none)
  ell(570, 340, 108, 42, ang: 14deg, fill: rgb("#8c96d8"), stroke: none)
  ell(512, 402, 27, 50, ang: 6deg, fill: rgb("#f4b6c2"), stroke: none)

  // ---- 区域文字 ----
  txt(128, 46, [热塑性], size: 10pt, fill: rgb("#333333"))
  txt(128, 66, [弹性体], size: 10pt, fill: rgb("#333333"))
  txt(652, 42, [半结晶], size: 10pt, fill: rgb("#1c7a1c"), weight: "bold", anchor: "east")
  txt(652, 62, [聚合物], size: 10pt, fill: rgb("#1c7a1c"), weight: "bold", anchor: "east")
  txt(652, 306, [半结晶], size: 10pt, fill: rgb("#1f2f8a"), weight: "bold", anchor: "east")
  txt(652, 326, [复合材料], size: 10pt, fill: rgb("#1f2f8a"), weight: "bold", anchor: "east")
  txt(478, 472, [无定形], size: 10pt, fill: rgb("#d12525"), weight: "bold")
  txt(500, 496, [聚合物], size: 10pt, fill: rgb("#d12525"), weight: "bold")

  // ---- 图例标记 ----
  let drawmark(kind, x, y, col) = {
    if kind == "sq-x" {
      rect(x - 7, y - 7, x + 7, y + 7, stroke: st(col, 0.9pt))
      ln((x - 7, y - 7), (x + 7, y + 7), stroke: st(col, 0.7pt))
      ln((x - 7, y + 7), (x + 7, y - 7), stroke: st(col, 0.7pt))
    } else if kind == "circ-x" {
      circle(x, y, 7, stroke: st(col, 0.9pt))
      ln((x - 5, y - 5), (x + 5, y + 5), stroke: st(col, 0.7pt))
      ln((x - 5, y + 5), (x + 5, y - 5), stroke: st(col, 0.7pt))
    } else if kind == "tri-x" {
      pl(((x, y - 8), (x - 8, y + 7), (x + 8, y + 7)), close: true, stroke: st(col, 0.9pt))
      ln((x - 5, y - 5), (x + 5, y + 5), stroke: st(col, 0.7pt))
      ln((x - 5, y + 5), (x + 5, y - 5), stroke: st(col, 0.7pt))
    } else if kind == "sq" {
      rect(x - 6, y - 6, x + 6, y + 6, stroke: st(col, 1.0pt))
    } else if kind == "circ" {
      circle(x, y, 7, stroke: st(col, 1.0pt))
    } else if kind == "tri" {
      pl(((x, y - 8), (x - 8, y + 7), (x + 8, y + 7)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "cv" {
      pl(((x - 8, y - 7), (x + 8, y - 7), (x, y + 8)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "ch" {
      pl(((x, y - 8), (x - 8, y + 7), (x + 8, y + 7)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "cl" {
      pl(((x - 7, y - 8), (x + 8, y), (x - 7, y + 8)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "cr" {
      pl(((x + 7, y - 8), (x - 8, y), (x + 7, y + 8)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "fsq" {
      rect(x - 6, y - 6, x + 6, y + 6, fill: col, stroke: none)
    } else if kind == "fcirc" {
      circle(x, y, 7, fill: col, stroke: none)
    } else if kind == "ftri" {
      pl(((x, y - 8), (x - 8, y + 7), (x + 8, y + 7)), close: true, fill: col, stroke: none)
    } else if kind == "fsemi" {
      pl(((x, y + 8), (x - 8, y - 7), (x + 8, y - 7)), close: true, fill: col, stroke: none)
    } else if kind == "fsq-x" {
      rect(x - 7, y - 7, x + 7, y + 7, fill: col, stroke: none)
      ln((x - 5, y - 5), (x + 5, y + 5), stroke: st(white, 1.0pt))
      ln((x - 5, y + 5), (x + 5, y - 5), stroke: st(white, 1.0pt))
    } else if kind == "fcirc-x" {
      circle(x, y, 7, fill: col, stroke: none)
      ln((x - 4, y - 4), (x + 4, y + 4), stroke: st(white, 1.0pt))
      ln((x - 4, y + 4), (x + 4, y - 4), stroke: st(white, 1.0pt))
    } else if kind == "fsemi-x" {
      pl(((x, y + 8), (x - 8, y - 7), (x + 8, y - 7)), close: true, fill: col, stroke: none)
      ln((x - 5, y), (x + 5, y), stroke: st(white, 1.0pt))
      ln((x, y + 4), (x, y - 4), stroke: st(white, 1.0pt))
    } else if kind == "fsemi-in" {
      pl(((x, y + 8), (x - 8, y - 7), (x + 8, y - 7)), close: true, fill: col, stroke: none)
    } else if kind == "fcirc-l" {
      circle(x, y, 7, fill: col, stroke: none)
    } else if kind == "half-circ" {
      circle(x, y, 7, stroke: st(col, 1.0pt))
      pl(((x, y - 7), (x, y + 7), (x - 7, y)), close: true, fill: col, stroke: none)
    } else if kind == "half-diamond" {
      pl(((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), close: true, stroke: st(col, 1.0pt))
      pl(((x, y - 8), (x, y + 8), (x - 8, y)), close: true, fill: col, stroke: none)
    } else if kind == "diamond" {
      pl(((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), close: true, stroke: st(col, 1.0pt))
    } else if kind == "fdiamond" {
      pl(((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), close: true, fill: col, stroke: none)
    } else if kind == "diamond-x" {
      pl(((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), close: true, stroke: st(col, 0.9pt))
      ln((x - 4, y), (x + 4, y), stroke: st(col, 0.7pt))
      ln((x, y - 4), (x, y + 4), stroke: st(col, 0.7pt))
    }
  }
  let col-o = rgb("#7a3a8a")
  let col-g = rgb("#1f6a2a")
  let col-b = rgb("#1f3f9a")
  let left = (
    ("sq-x", "TPU"), ("circ-x", "TPE"), ("tri-x", "TPC"), ("sq", "ABS"), ("circ", "ASA"),
    ("ch", "PC"), ("cv", "PC/ABS"), ("diamond", "PPSU"), ("cl", "PEI"), ("fsq", "PLA"),
    ("fcirc", "PET"), ("ftri", "PA6"),
  )
  let right = (
    ("ch", "PA12"), ("fdiamond", "PVDF"), ("fsemi", "PEEK"), ("cr", "PP"), ("fsq-x", "PET-CF"),
    ("fcirc-x", "PA-CF"), ("fsemi-x", "PA12-CF"), ("fsemi-x", "PEEK-CF"), ("diamond", "PP-Glass"),
    ("half-circ", "PP-CF10"), ("half-diamond", "PP-CF20"),
  )
  for (i, (k, s)) in left.enumerate() {
    let y = 152 + i * 33
    drawmark(k, 45, y, col-o)
    txt(64, y, s, size: 8pt, anchor: "west")
  }
  for (i, (k, s)) in right.enumerate() {
    let y = 152 + i * 33
    let c = if i < 4 { col-g } else { col-b }
    drawmark(k, 278, y, c)
    txt(297, y, s, size: 8pt, anchor: "west")
  }

  // ---- 数据点（按原图位置近似）----
  drawmark("sq-x", 65, 80, col-g)
  drawmark("circ-x", 55, 60, col-g)
  drawmark("tri-x", 48, 55, col-g)
  // 绿色半结晶区
  drawmark("fsq-x", 470, 28, col-g)
  drawmark("fcirc", 510, 135, col-g)
  drawmark("fdiamond", 505, 168, col-g)
  drawmark("ftri", 520, 228, col-g)
  drawmark("fsemi-in", 495, 305, col-g)
  drawmark("ftri", 480, 310, col-g)
  drawmark("fsq-x", 490, 390, col-g)
  // 粉色无定形
  drawmark("circ", 485, 360, rgb("#d12525"))
  drawmark("cv", 490, 405, rgb("#d12525"))
  drawmark("ch", 478, 420, rgb("#d12525"))
  drawmark("diamond", 505, 430, rgb("#d12525"))
  // 蓝色复合材料
  drawmark("fsq-x", 510, 300, col-b)
  drawmark("fsq-x", 575, 355, col-b)
  drawmark("diamond-x", 600, 385, col-b)
  drawmark("half-circ", 590, 330, col-b)
  drawmark("half-diamond", 625, 355, col-b)
  drawmark("fsemi-in", 630, 400, col-b)
  drawmark("fcirc", 590, 420, col-b)
  drawmark("fdiamond", 545, 310, col-b)
  drawmark("ch", 610, 355, col-b)
  drawmark("fcirc", 645, 440, col-b)
})
