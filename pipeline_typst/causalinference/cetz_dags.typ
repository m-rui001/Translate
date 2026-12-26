// ============================================================
//  用 CeTZ 重绘的关键因果图（中文标签与注释；对照原书图 1.1、6.1、7.1–7.3、8.1、16.1）
//  节点沿用原书字母约定：L 混杂因素 / A 处理 / Y 结局 / U 未观测共同原因 / Z 工具变量 / C 选择变量
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// CeTZ 重绘图的外框与图题
#let cetz-fig(num, body) = block(width: 100%, breakable: false, above: 0.9em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: false)
  #let orig = (
    "1.1": "figures/fig_1.1.jpeg",
    "6.1": "figures/fig_6.1.jpeg",
    "7.1": "figures/fig_7.1.jpeg",
    "7.2": "figures/fig_7.2.jpeg",
    "7.3": "figures/fig_7.3.jpeg",
    "8.1": "figures/fig_8.1.jpeg",
    "16.1": "figures/fig_16.1.jpeg",
  )
  #let shown = if num in orig { image(orig.at(num), width: 92%) } else { scale(122%, reflow: true, body) }
  #align(center, shown)
  #v(0.35em)
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9pt, fill: luma(55))[图 #num]
  ]
]

// 通用有向箭头：细黑线 + 实心箭头
#let _arr-stroke = (paint: luma(20), thickness: 0.65pt)
#let _arr-mark = (mark: (end: "stealth", scale: 0.62, fill: luma(20)))

// 结点文字（与原书一致，数学斜体变量大写）
#let _v(x, y, label) = draw.content((x, y), text(size: 12.5pt, weight: "medium", $#label$), anchor: "center")

// ---------- 图 1.1：因果与关联的区分 ----------
// 上方菱形表示目标人群，右半灰色 = 未处理组；下方分别对比反事实均值与条件均值。
#let dag_fig_1_1() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  let grey = luma(175)
  let light = luma(250)

  // 顶部：目标人群菱形（左半白 = 处理组，右半灰 = 未处理组）
  let T = (0, 1.18); let L = (-0.62, 0.58); let R = (0.62, 0.58); let B = (0, -0.02)
  line(T, L, B, close: true, fill: light, stroke: 0.7pt + luma(20))
  line(T, R, B, close: true, fill: grey, stroke: 0.7pt + luma(20))
  line(T, B, stroke: 0.55pt + luma(20))
  content((0, 1.5), text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt)[目标人群], anchor: "center")
  content((-1.15, 0.90), text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)[处理组], anchor: "center")
  content((1.15, 0.90), text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)[未处理组], anchor: "center")

  // 两条分叉箭头：左侧因果，右侧关联
  line((-0.16, 0.14), (-0.66, -0.28), stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.62))
  line((0.16, 0.14), (0.66, -0.28), stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.62))
  content((-0.95, -0.58), text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt)[因果], anchor: "center")
  content((0.95, -0.58), text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt)[关联], anchor: "center")

  // 左下：因果对比 —— 反事实均值 E[Y^(a=1)] 与 E[Y^(a=0)]
  let dia(cx, cy, r, fillc) = line((cx, cy + r), (cx + r, cy), (cx, cy - r), (cx - r, cy), close: true, fill: fillc, stroke: 0.7pt + luma(20))
  dia(-3.15, -1.38, 0.40, light)
  dia(-1.50, -1.38, 0.40, grey)
  content((-2.325, -1.38), text(size: 8pt)[对比], anchor: "center")
  content((-3.15, -2.02), $E[Y^(a=1)]$, anchor: "center")
  content((-1.50, -2.02), $E[Y^(a=0)]$, anchor: "center")

  // 右下：关联对比 —— 处理组与未处理组的条件均值，分别为菱形的左/右半
  let cx = 1.10; let cy = -1.38; let rr = 0.40
  line((cx, cy + rr), (cx - rr, cy), (cx, cy - rr), close: true, fill: light, stroke: 0.7pt + luma(20))
  line((cx, cy + rr), (cx, cy - rr), stroke: 0.55pt + luma(20))
  let cx2 = 3.60
  line((cx2, cy + rr), (cx2 + rr, cy), (cx2, cy - rr), close: true, fill: grey, stroke: 0.7pt + luma(20))
  line((cx2, cy + rr), (cx2, cy - rr), stroke: 0.55pt + luma(20))
  content((2.35, -1.38), text(size: 8pt)[对比], anchor: "center")
  content((1.10, -2.02), $E[Y | A = 1]$, anchor: "center")
  content((3.60, -2.02), $E[Y | A = 0]$, anchor: "center")
})

// ---------- 图 6.1 / 7.1：L 同时作用于 A 与 Y ----------
// L→A、A→Y，上方弧线为 L→Y 的直接效应（L 是 A 与 Y 的共同原因）。
#let _dag_lay() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  _v(0, 0, "L"); _v(2.2, 0, "A"); _v(4.4, 0, "Y")
  line((0.28, 0), (1.92, 0), .._arr-mark)
  line((2.48, 0), (4.12, 0), .._arr-mark)
  // 弧线：从 L 到 Y，向上隆起
  bezier((0.40, 0.20), (4.00, 0.20), (1.25, 0.85), (3.15, 0.85), stroke: 0.65pt + luma(20), mark: _arr-mark.mark)
})

#let dag_fig_6_1() = _dag_lay()
#let dag_fig_7_1() = _dag_lay()

// ---------- 图 7.2：U 是 L 与 Y 的共同原因，且 L→A→Y ----------
#let dag_fig_7_2() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  _v(0, 0.85, "L"); _v(2.2, 0.85, "A"); _v(4.4, 0.85, "Y")
  _v(0.25, -0.80, "U")
  line((0.28, 0.85), (1.92, 0.85), .._arr-mark)
  line((2.48, 0.85), (4.12, 0.85), .._arr-mark)
  line((0.10, -0.62), (-0.00, 0.55), .._arr-mark)          // U → L
  line((0.50, -0.60), (4.25, 0.58), .._arr-mark)           // U → Y
})

// ---------- 图 7.3：U 同时影响 L 与 A，L 另有到 Y 的弧线 ----------
#let dag_fig_7_3() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  _v(0, 0.85, "L"); _v(2.2, 0.85, "A"); _v(4.4, 0.85, "Y")
  _v(0.30, -0.80, "U")
  line((0.28, 0.85), (1.92, 0.85), .._arr-mark)
  line((2.48, 0.85), (4.12, 0.85), .._arr-mark)
  bezier((0.42, 1.05), (4.00, 1.05), (1.25, 1.68), (3.15, 1.68), stroke: 0.65pt + luma(20), mark: _arr-mark.mark)
  line((0.12, -0.60), (0.02, 0.56), .._arr-mark)           // U → L
  line((0.50, -0.60), (1.98, 0.62), .._arr-mark)           // U → A
})

// ---------- 图 8.1：A→Y→C（对撞点 C 被框选，条件化于 C 会打开路径） ----------
#let dag_fig_8_1() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  _v(0, 0, "A"); _v(2.2, 0, "Y")
  // C 置于方框内，表示被选择/条件化的变量
  rect((3.55, -0.34), (4.25, 0.34), fill: white, stroke: 0.75pt + luma(20))
  _v(3.90, 0, "C")
  line((0.28, 0), (1.92, 0), .._arr-mark)
  line((2.48, 0), (3.50, 0), .._arr-mark)
  bezier((0.42, 0.20), (3.60, 0.20), (1.25, 0.85), (2.85, 0.85), stroke: 0.65pt + luma(20), mark: _arr-mark.mark)
})

// ---------- 图 16.1：工具变量 Z 通过 A 影响 Y，U 同时混杂 A 与 Y ----------
#let dag_fig_16_1() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(20), thickness: 0.65pt))
  _v(0, 0.85, "Z"); _v(2.2, 0.85, "A"); _v(4.4, 0.85, "Y")
  _v(0.35, -0.80, "U")
  line((0.28, 0.85), (1.92, 0.85), .._arr-mark)
  line((2.48, 0.85), (4.12, 0.85), .._arr-mark)
  line((0.48, -0.60), (1.98, 0.62), .._arr-mark)           // U → A
  line((0.62, -0.60), (4.25, 0.58), .._arr-mark)           // U → Y
})
