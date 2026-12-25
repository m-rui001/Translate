// =====================================================================
// 图 4.13 —— 群体大小与细菌基因组基因数量之间的关系
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.13.png（1280×493）
// 两幅散点图：(A) 基因数量 vs dN/dS；(B) 基因数量 vs 有效群体大小 N_e。
// 蓝色空心圆（带竖直误差棒）为数据点，橙色为少数突出点；B 中红线为回归线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 493 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#1f77b4")
#let orange = rgb("#d95f02")

// 面板坐标框（像素）：A、B 两栏
#let ax-a = (l: 78, r: 632, t: 42, b: 438)
#let ax-b = (l: 704, r: 1248, t: 42, b: 438)

// 数据坐标 → 像素
#let xa(v) = ax-a.l + (v / 0.205) * (ax-a.r - ax-a.l)
#let xb(v) = ax-b.l + ((v - 5.5) / (12 - 5.5)) * (ax-b.r - ax-b.l)
#let ylog(v) = ax-a.b - ((calc.log(v, base: 10) - 3.0) / 1.0) * (ax-a.b - ax-a.t) // 10^3..10^4

// 面板 A 点集：(dN/dS, 基因数)
#let pts-a = ((0.053, 3417), (0.054, 2516), (0.041, 2706), (0.078, 3092), (0.077, 2909), (0.065, 2934), (0.036, 4070), (0.067, 3275), (0.105, 1291), (0.042, 2458), (0.063, 2706), (0.067, 2149), (0.064, 3182), (0.046, 5438), (0.068, 4225), (0.047, 2195), (0.052, 2734), (0.069, 2968), (0.05, 2008), (0.049, 4497), (0.18, 2183), (0.066, 1580), (0.059, 4511), (0.036, 2638), (0.056, 2079), (0.067, 2664), (0.036, 4029), (0.07, 3830), (0.084, 2973), (0.06, 1721), (0.069, 2163), (0.05, 1793), (0.041, 2411), (0.081, 1240), (0.036, 3244), (0.084, 3219), (0.036, 1174), (0.064, 2093), (0.038, 4236), (0.078, 2803), (0.062, 3240), (0.087, 3243), (0.067, 3332), (0.036, 4762), (0.075, 3239), (0.036, 2351), (0.073, 1375), (0.055, 4106), (0.036, 5375), (0.068, 2573), (0.064, 3494), (0.06, 4237), (0.046, 2479), (0.077, 2680), (0.042, 4138), (0.084, 2205))
// 面板 B 点集：(N_e ×10^8, 基因数)
#let pts-b = ((7.85, 3472), (10.29, 5989), (7.74, 2706), (9.73, 8912), (7.86, 1614), (9.98, 8333), (10.89, 8912), (9.09, 4169), (11.6, 8912), (8.34, 2087), (9.31, 5506), (8.82, 4140), (9.5, 7647), (10.41, 8731), (7.23, 3159), (7.64, 2478), (7.58, 2623), (8.34, 3901), (11.6, 8912), (10.13, 3862), (8.88, 5924), (9.1, 5632), (9.31, 3251), (9.82, 4335), (11.26, 8769), (9.95, 6649), (10.25, 5645), (10.3, 7178), (10.59, 8912), (9.36, 3667), (10.04, 8535), (11.01, 8426), (9.81, 7930), (9.51, 6146), (9.4, 4058), (8.08, 2660), (9.85, 8912), (10.27, 8912), (10.06, 8912), (9.4, 7631), (11.15, 8912), (8.44, 8912), (9.47, 8589), (10.16, 4268), (11.6, 8912), (9.39, 7543), (9.34, 3474), (9.08, 5595), (10.43, 8912), (9.27, 8912), (8.36, 5132), (10.42, 6975), (7.23, 1506), (9.46, 6980), (10.9, 6062), (9.2, 6670))

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1280, 493), fill: white, stroke: none)

  // ---------------- 面板 A ----------------
  draw.rect(P(ax-a.l, ax-a.t), P(ax-a.r, ax-a.b), stroke: 0.7pt, fill: none)
  // 坐标轴刻度与标签
  for (v, lab) in ((0.05, "0.05"), (0.1, "0.1"), (0.15, "0.15"), (0.2, "0.2")) {
    draw.line(P(xa(v), ax-a.b), P(xa(v), ax-a.b - 7), stroke: 0.6pt)
    draw.content(P(xa(v), ax-a.b + 6), text(size: 8pt)[#lab], anchor: "center")
  }
  for (v, lab) in ((1000, "10³"), (10000, "10⁴")) {
    draw.line(P(ax-a.l, ylog(v)), P(ax-a.l + 7, ylog(v)), stroke: 0.6pt)
    draw.content(P(ax-a.l - 6, ylog(v)), text(size: 8pt)[#lab], anchor: "east")
  }
  // 轴标题
  draw.content(P(355, 480), text(size: 9pt)[dN/dS], anchor: "center")
  draw.content(P(22, 253), text(size: 10pt, rotate(-90deg, reflow: true)[× [基因数]]), anchor: "center")
  draw.content(P(4, 16), text(size: 12pt)[A], anchor: "north-west")

  // 数据点（蓝色空心圆 + 竖直误差棒）
  for pt in pts-a {
    let x = pt.at(0)
    let y = pt.at(1)
    let px = xa(x)
    let py = ylog(y)
    draw.line(P(px, py - 18), P(px, py + 18), stroke: 0.7pt + blue)
    draw.circle(P(px, py), radius: 1.7pt, stroke: 0.8pt + blue, fill: white)
  }
  // 橙色突出点
  for (x, y) in ((0.068, 1050), (0.059, 6800), (0.075, 6100), (0.088, 2100), (0.112, 1400), (0.083, 2000)) {
    draw.line(P(xa(x), ylog(y) - 18), P(xa(x), ylog(y) + 18), stroke: 0.7pt + orange)
    draw.circle(P(xa(x), ylog(y)), radius: 1.3pt, stroke: 0.8pt + orange, fill: white)
  }

  // ---------------- 面板 B ----------------
  draw.rect(P(ax-b.l, ax-b.t), P(ax-b.r, ax-b.b), stroke: 0.7pt, fill: none)
  for v in range(6, 13) {
    draw.line(P(xb(v), ax-b.b), P(xb(v), ax-b.b - 7), stroke: 0.6pt)
    draw.content(P(xb(v), ax-b.b + 6), text(size: 8pt)[#v], anchor: "center")
  }
  for (v, lab) in ((1000, "10³"), (10000, "10⁴")) {
    draw.line(P(ax-b.l, ylog(v)), P(ax-b.l + 7, ylog(v)), stroke: 0.6pt)
    draw.content(P(ax-b.l - 6, ylog(v)), text(size: 8pt)[#lab], anchor: "east")
  }
  draw.content(P(976, 480), text(size: 9pt)[N#sub[e]], anchor: "center")
  draw.content(P(1228, 480), text(size: 8pt)[×10⁸], anchor: "center")
  draw.content(P(648, 253), text(size: 10pt, rotate(-90deg, reflow: true)[× [基因数]]), anchor: "center")
  draw.content(P(660, 12), text(size: 12pt)[B], anchor: "north-west")

  // 回归红线（从左下 (5.5, ~1000) 到右上 (12, ~7000)）
  draw.line(P(xb(5.55), ylog(970)), P(xb(12.0), ylog(6900)), stroke: 1.6pt + rgb("#e41a1c"))

  // 数据点
  for pt in pts-b {
    let x = pt.at(0)
    let y = pt.at(1)
    let px = xb(x)
    let py = ylog(y)
    draw.line(P(px, py - 18), P(px, py + 18), stroke: 0.7pt + blue)
    draw.circle(P(px, py), radius: 1.3pt, stroke: 0.8pt + blue, fill: white)
  }
  for (x, y) in ((6.1, 3200), (8.1, 6200), (8.8, 3200), (9.4, 1700), (9.15, 3400), (9.85, 7000), (10.0, 1300), (10.6, 6200), (10.9, 4000)) {
    draw.line(P(xb(x), ylog(y) - 18), P(xb(x), ylog(y) + 18), stroke: 0.7pt + orange)
    draw.circle(P(xb(x), ylog(y)), radius: 1.3pt, stroke: 0.8pt + orange, fill: white)
  }
})
