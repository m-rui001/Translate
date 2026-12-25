// =====================================================================
// 图 11.26 —— 扩散系数预测值 D12 与实测值的比较（双对数坐标）
// 原图：figures/fig11-26.png（1539×1136）
// 说明：对角虚线为 D12,pred = D12,meas；不同溶剂用不同颜色/符号表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1539
#let H = 1136
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let X0 = 115.0
#let X1 = 1490.0
#let Y0 = 20.0
#let Y1 = 985.0
#let px(v) = X0 + (calc.log(v, base: 10) - calc.log(0.2, base: 10)) / (calc.log(10, base: 10) - calc.log(0.2, base: 10)) * (X1 - X0)
#let py(v) = Y1 - (calc.log(v, base: 10) - calc.log(0.2, base: 10)) / (calc.log(10, base: 10) - calc.log(0.2, base: 10)) * (Y1 - Y0)

#let green = rgb("#4e8a1e")
#let redc = rgb("#c01c1c")
#let purple = rgb("#5a2d82")
#let orange = rgb("#e06a10")
#let maroon = rgb("#7b1a4a")
#let gold = rgb("#d4a017")
#let navy = rgb("#1f2e6c")
#let blue = rgb("#2e5fa3")

// 标记
#let mk(kind, x, y, col) = {
  let p = (px(x), py(y))
  if kind == "diamond" {
    pl(((p.at(0), p.at(1) - 11), (p.at(0) + 9, p.at(1)), (p.at(0), p.at(1) + 11), (p.at(0) - 9, p.at(1))),
      fill: white, stroke: st(col, 2.2pt), close: true)
  } else if kind == "circle" {
    draw.circle(P(p.at(0), p.at(1)), radius: 9 * u, fill: white, stroke: st(col, 2.2pt))
  } else if kind == "pent" {
    pl(((p.at(0), p.at(1) - 12), (p.at(0) + 11, p.at(1) - 2), (p.at(0) + 7, p.at(1) + 10),
      (p.at(0) - 7, p.at(1) + 10), (p.at(0) - 11, p.at(1) - 2)),
      fill: white, stroke: st(col, 2.2pt), close: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  rect(X0, Y0, X1, Y1, stroke: st(ink, 2.6pt))
  // 刻度
  for (v, lab) in ((0.2, [0.2]), (0.5, [0.5]), (1, [1]), (2, [2]), (5, [5]), (10, [10])) {
    txt(px(v), Y1 + 34, lab, size: 10pt)
    pl(((px(v), Y1), (px(v), Y1 - 18)), stroke: st(ink, 2.0pt))
  }
  for (v, lab) in ((0.2, [0.2]), (0.5, [0.5]), (1, [1]), (2, [2]), (5, [5]), (10, [10])) {
    txt(X0 - 18, py(v), lab, size: 10pt, anchor: "east")
    pl(((X0, py(v)), (X0 + 18, py(v))), stroke: st(ink, 2.0pt))
  }
  // 对角虚线
  draw.line(P(px(0.23), py(0.23)), P(px(9.0), py(9.0)), stroke: st(navy, 1.8pt, dash: (12pt, 8pt)))

  // 标题与轴标签
  txt(700, 1090, ["实测" $D_(12), [10^9 times "m"^2 \/ "s"]$], size: 12pt)
  txt(45, 500, rotate(-90deg, reflow: true)[Predicted $D_(12)$, $[10^9 times "m"^2 \/ "s"]$], size: 11pt)

  // ================= 图例 =================
  txt(330, 95, [溶剂], size: 11pt)
  let names = ([丙酮], [苯], [丁醇], [氯仿], [乙醇], [乙酸乙酯],
    [庚烷], [己烷])
  let kinds = ("diamond", "circle", "circle", "pent", "diamond", "diamond", "diamond", "pent")
  let cols = (green, redc, purple, orange, maroon, gold, navy, blue)
  for i in range(0, 8) {
    let yy = 140 + i * 48
    // 在屏幕坐标直接画图例符号
    let cx = 330
    if kinds.at(i) == "diamond" {
      let col = cols.at(i)
      pl(((cx, yy - 12), (cx + 10, yy), (cx, yy + 12), (cx - 10, yy)), fill: white, stroke: st(col, 2.2pt), close: true)
    } else if kinds.at(i) == "circle" {
      let col = cols.at(i)
      draw.circle(P(cx, yy), radius: 10 * u, fill: white, stroke: st(col, 2.2pt))
    } else {
      let col = cols.at(i)
      pl(((cx, yy - 13), (cx + 11, yy - 3), (cx + 7, yy + 10), (cx - 7, yy + 10), (cx - 11, yy - 3)),
        fill: white, stroke: st(col, 2.2pt), close: true)
    }
    txt(360, yy, names.at(i), size: 10pt, anchor: "west")
  }

  // ================= 数据点（近似分布） =================
  // Acetone 绿色菱形（高值区）
  for (x, y) in ((3.3, 3.4), (3.7, 3.6), (4.2, 3.8), (4.7, 4.0)) { mk("diamond", x, y, green) }
  // Benzene 红色圆（中等）
  for (x, y) in ((1.8, 1.75), (2.0, 1.9), (2.2, 2.05), (2.3, 2.15), (2.4, 2.1), (2.5, 2.2),
    (2.6, 2.15), (2.8, 2.35), (3.0, 2.5), (3.3, 2.7)) { mk("circle", x, y, redc) }
  // Butanol 紫色圆（低值区）
  for (x, y) in ((0.28, 0.34), (0.42, 0.50), (0.42, 0.42), (0.50, 0.48), (0.55, 0.55), (0.60, 0.60),
    (0.62, 0.52), (0.90, 0.55), (1.0, 0.62), (1.05, 0.68), (1.05, 0.78), (1.25, 0.80),
    (1.35, 0.82)) { mk("circle", x, y, purple) }
  // Chloroform 橙色五边形
  for (x, y) in ((2.0, 1.8), (2.1, 1.85), (2.2, 2.0), (2.3, 2.1), (2.4, 2.2), (2.6, 2.3),
    (3.0, 2.5), (3.2, 2.6)) { mk("pent", x, y, orange) }
  // Ethanol 褐红菱形
  for (x, y) in ((0.50, 0.60), (0.50, 0.65), (0.60, 0.70), (0.85, 0.90), (1.0, 1.0), (1.15, 1.10),
    (1.2, 1.15), (1.3, 1.2), (1.5, 1.35), (1.55, 1.25), (1.6, 1.2)) { mk("diamond", x, y, maroon) }
  // Ethyl Acetate 金色菱形
  for (x, y) in ((2.0, 1.85), (2.2, 2.0), (2.3, 2.15), (2.5, 2.3), (2.7, 2.5), (3.0, 2.7),
    (3.5, 2.9)) { mk("diamond", x, y, gold) }
  // Heptane 深蓝菱形
  for (x, y) in ((3.0, 2.5), (3.3, 2.75), (3.6, 2.95), (4.0, 3.25), (5.0, 3.7), (6.0, 4.2),
    (8.2, 5.1), (8.5, 5.2), (8.6, 5.3)) { mk("diamond", x, y, navy) }
  // Hexane 蓝色五边形
  for (x, y) in ((2.3, 2.2), (2.4, 2.3), (2.5, 2.4), (2.6, 2.45), (2.7, 2.6), (3.8, 3.2),
    (4.0, 3.5), (4.5, 3.7)) { mk("pent", x, y, blue) }
})
