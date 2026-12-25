// =====================================================================
// 图 11.27 —— 二元系扩散系数 D12 随组成 x1 的变化
// 原图：figures/fig11-27.png（1065×1049）
// 说明：三条虚线曲线分别为正庚烷–苯（55°C）、乙醇–水（65°C）、
//       乙醇–水（25°C），离散符号为实验数据。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1065
#let H = 1049
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, lang: "zh", region: "cn")

#let green = rgb("#2e7d1e")
#let redc = rgb("#c01c1c")
#let purple = rgb("#5a2d82")

#let X0 = 80.0
#let X1 = 1005.0
#let Y0 = 25.0
#let Y1 = 880.0
#let px(x) = X0 + x * (X1 - X0)
#let py(v) = Y1 - v / 6.0 * (Y1 - Y0)

// 菱形/圆数据点
#let dm(x, v, col) = {
  let p = (px(x), py(v))
  pl(((p.at(0), p.at(1) - 11), (p.at(0) + 9, p.at(1)), (p.at(0), p.at(1) + 11), (p.at(0) - 9, p.at(1))),
    fill: white, stroke: st(col, 2.2pt), close: true)
}
#let cm(x, v, col) = {
  let p = (px(x), py(v))
  draw.circle(P(p.at(0), p.at(1)), radius: 9 * u, fill: white, stroke: st(col, 2.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  rect(X0, Y0, X1, Y1, stroke: st(ink, 2.4pt))
  // 刻度
  for (x, lab) in ((0, [0]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8]), (1, [1])) {
    pl(((px(x), Y1), (px(x), Y1 + 16)), stroke: st(ink, 2.0pt))
    txt(px(x), Y1 + 36, lab, size: 10pt)
  }
  for (v, lab) in ((0, [0.0]), (1.0, [1.0]), (2.0, [2.0]), (3.0, [3.0]), (4.0, [4.0]), (5.0, [5.0]), (6.0, [6.0])) {
    pl(((X0, py(v)), (X0 - 16, py(v))), stroke: st(ink, 2.0pt))
    txt(X0 - 24, py(v), lab, size: 10pt, anchor: "east")
  }
  txt(35, 450, rotate(-90deg, reflow: true)[Diffusion Coefficient, $D_(12)$, $[10^9 times "m"^2 \/ "s"]$], size: 11pt)
  txt(540, 1020, [摩尔分数 $x_1$], size: 12pt)

  // ================= 三条曲线 =================
  // 正庚烷–苯（绿色，上升）
  let c1 = ()
  for i in range(0, 42) {
    let x = i / 41
    let v = 2.75 - 0.12 * calc.exp(-((x - 0.08) / 0.05) * ((x - 0.08) / 0.05)) + 2.85 * calc.pow(x, 1.15)
    c1.push((px(x), py(v)))
  }
  curve(c1, stroke: st(green, 1.8pt, dash: (12pt, 8pt)))
  // 乙醇–水 65°C（红色，先降后升）
  let c2 = ()
  for i in range(0, 42) {
    let x = i / 41
    let v = 2.85 - 1.25 * calc.sin(calc.pi * calc.pow(x, 0.75)) * 0.95 + 0.35 * calc.pow(x, 2.2)
    c2.push((px(x), py(v)))
  }
  curve(c2, stroke: st(redc, 1.8pt, dash: (12pt, 8pt)))
  // 乙醇–水 25°C（紫色，先降后升）
  let c3 = ()
  for i in range(0, 42) {
    let x = i / 41
    let v = 1.30 - 0.82 * calc.sin(calc.pi * calc.pow(x, 0.72)) + 0.10 * calc.pow(x, 2.6)
    c3.push((px(x), py(v)))
  }
  curve(c3, stroke: st(purple, 1.8pt, dash: (12pt, 8pt)))

  // ================= 数据点 =================
  // 正庚烷–苯
  for (x, v) in ((0, 2.76), (0.1, 2.68), (0.2, 2.70), (0.3, 2.82), (0.4, 3.02), (0.5, 3.32),
    (0.6, 3.55), (0.7, 4.08), (0.8, 4.46), (0.9, 5.00), (1, 5.55)) {
    dm(x, v, green)
  }
  // 乙醇–水 65°C
  for (x, v) in ((0, 2.84), (0.04, 2.08), (0.12, 1.62), (0.22, 1.32), (0.30, 1.33), (0.44, 1.64),
    (0.62, 2.30), (0.80, 2.45), (1, 2.78)) {
    cm(x, v, redc)
  }
  // 乙醇–水 25°C
  for (x, v) in ((0, 1.32), (0.04, 0.93), (0.12, 0.62), (0.22, 0.55), (0.30, 0.52), (0.44, 0.65),
    (0.62, 0.80), (0.80, 0.96), (1, 1.08)) {
    cm(x, v, purple)
  }

  // ================= 图例 =================
  txt(300, 75, [Species 1–Species 2], size: 11pt, style: "italic")
  dm(0.25, 5.0, green)
  txt(px(0.28), py(5.0), [$n$-heptane–benzene (55°C)], size: 10pt, anchor: "west")
  cm(0.25, 4.6, redc)
  txt(px(0.28), py(4.6), [ethanol–water (65°C)], size: 10pt, anchor: "west")
  cm(0.25, 4.2, purple)
  txt(px(0.28), py(4.2), [ethanol–water (25°C)], size: 10pt, anchor: "west")
})
