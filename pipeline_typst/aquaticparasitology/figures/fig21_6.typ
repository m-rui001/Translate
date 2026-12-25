// ─────────────────────────────────────────────────────────────────────────────
// 图 21.6  宿主质量 1.25 kg 时各比值随环境污染物浓度的变化（a、b 两幅离散点图）
//   横轴：Pollutant concentration in environment（0–10000，刻度间隔 2000）；
//   纵轴：P, H, and Pollutant Concs（log10 刻度 1e+01 / 1e-01 / 1e-03 / 1e-05）。
//   图例：H/K（蓝）、P/H（红）、Th/H（绿）、Tp/P（橙）。
//   a：H/K 单调下降、Th/H 上升、P/H 仅在 x=0 处有一个点；
//   b：x≈1330 与 x≈1670 处出现竖直点列（分岔/跃迁），P/H 在 x≈1670 后降至底部。
//   点的位置按原图像素逐点量取（x 按 1000/3 等间距，y 为 log10 读数）。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 5.74cm, margin: 0pt)
#set text(font: "Arial", size: 7.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 701
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 颜色（原图取色）
#let cHK = rgb("#4a51aa")
#let cPH = rgb("#d92e1c")
#let cThH = rgb("#77c310")
#let cTpP = rgb("#f4a411")
#let cOf = (HK: cHK, PH: cPH, ThH: cThH, TpP: cTpP)

// 坐标换算：x 每 1000 单位 69.3px（0 在 102.5/943.5px）；y 每数量级 51.2px（1e+01 在 298.5px）
#let XSTEP = 69.3
#let YSTEP = 51.2

// 空心圆点
#let dot(x, y, col) = draw.circle(P(x, y), radius: 4.8 * u, fill: white, stroke: (paint: col, thickness: 1.2pt))

// 画点列：pts 为 (x 千单位, log10 值) 序列
#let series(xz, yz, pts, col) = {
  for p in pts { dot(xz + XSTEP * p.at(0), yz - YSTEP * (p.at(1) - 1.0), col) }
}

// 等间距主序列（i=0..30，x=333.33*i）
#let main(xz, yz, logv, col, i0: 0) = {
  for k in range(0, logv.len()) {
    dot(xz + XSTEP * (i0 + k) / 3.0, yz - YSTEP * (logv.at(k) - 1.0), col)
  }
}

// 竖直点列（x 固定，log10 从 lo 到 hi 等距 n 点）
#let vcol(xz, yz, x, lo, hi, n, col) = {
  for k in range(0, n) {
    let v = lo + (hi - lo) * k / (n - 1)
    dot(xz + XSTEP * x, yz - YSTEP * (v - 1.0), col)
  }
}

// 子图边框 + 刻度 + 标签
#let frame(x0, x1, y0, y1, xz, yz) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.8pt))
  // 横轴刻度 0,2000,...,10000
  for k in range(0, 6) {
    let tx = xz + XSTEP * 2 * k
    draw.line(P(tx, y1), P(tx, y1 + 13), stroke: 1.6pt)
    draw.content(P(tx, y1 + 36), text(size: 8pt, weight: "bold", str(2000 * k)), anchor: "center")
  }
  // 纵轴四档刻度与标签
  for k in range(0, 4) {
    let ty = yz + YSTEP * 2 * k
    draw.line(P(x0, ty), P(x0 - 12, ty), stroke: 1.6pt)
    let lab = (["1e+01"], ["1e-01"], ["1e-03"], ["1e-05"]).at(k)
    draw.content(P(x0 - 29, ty), text(size: 5.6pt, weight: "bold", rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -5.74cm), fill: white, stroke: none)

  // ── 顶部图例：H/K、P/H、Th/H、Tp/P ──
  draw.rect(P(477, 5), P(1216, 101), fill: white, stroke: (paint: black, thickness: 1.6pt))
  let leg(a, b, col, txt, tx) = {
    draw.line(P(a, 52), P(b, 52), stroke: (paint: col, thickness: 3.2pt, cap: "round"))
    draw.content(P(tx, 52), text(size: 9pt, weight: "bold", txt), anchor: "center")
  }
  leg(502, 575, cHK, [H/K], 632)
  leg(676, 748, cPH, [P/H], 795)
  leg(840, 912, cThH, [Th/H], 965)
  leg(1028, 1100, cTpP, [Tp/P], 1153)

  // ── 框架、面板字母、标题 ──
  frame(73, 824, 215, 622, 102.5, 298.5)
  frame(914, 1665, 215, 622, 943.5, 298.5)
  draw.content(P(94, 180), text(size: 17pt, weight: "bold", [a]), anchor: "center")
  draw.content(P(937, 180), text(size: 17pt, weight: "bold", [b]), anchor: "center")
  draw.content(P(442, 180), text(size: 12.5pt, weight: "bold", [宿主质量：1.25 kg]), anchor: "center")
  draw.content(P(1283, 180), text(size: 12.5pt, weight: "bold", [宿主质量：1.25 kg]), anchor: "center")

  // ── 子图 a ──
  // H/K：由 ≈0.8 单调降至 ≈4.6e-5
  main(102.5, 298.5, (-0.1, -0.16, -0.21, -0.26, -0.32, -0.38, -0.44, -0.52, -0.6, -0.68, -0.78, -0.89, -1.01, -1.15, -1.28, -1.43, -1.59, -1.76, -1.93, -2.11, -2.29, -2.49, -2.69, -2.88, -3.09, -3.29, -3.49, -3.71, -3.91, -4.13, -4.34), cHK)
  // P/H：仅 x=0 一个点（≈8e-5）
  series(102.5, 298.5, ((0, -4.1),), cPH)
  // Th/H：由 ≈0.03 上升至 ≈200
  main(102.5, 298.5, (-1.52, 1.03, 1.31, 1.47, 1.58, 1.67, 1.74, 1.8, 1.84, 1.89, 1.93, 1.97, 2.0, 2.02, 2.04, 2.09, 2.12, 2.14, 2.16, 2.2, 2.21, 2.23, 2.26, 2.28, 2.3, 2.31, 2.31, 2.33, 2.34, 2.35, 2.33), cThH)

  // ── 子图 b ──
  // H/K：由 ≈3e-3 下降，x≈5700 后落到 1e-5 以下
  main(943.5, 298.5, (-2.48, -2.48, -2.5, -2.53, -2.64, -2.86, -3.05, -3.24, -3.44, -3.64, -3.83, -4.02, -4.22, -4.42, -4.61, -4.81, -5.0, -5.16), cHK)
  // P/H：先在 ≈5 附近缓降，x≈1330 处竖直点列（0.17→0.11），x≈1670 处竖直点列（-3.55→-4.18）
  series(943.5, 298.5, ((0, 0.7), (0.33, 0.69), (0.67, 0.67), (1.0, 0.6)), cPH)
  series(943.5, 298.5, ((1.34, 0.17), (1.34, 0.11)), cPH)
  vcol(943.5, 298.5, 1.675, -4.18, -3.55, 10, cPH)
  // Th/H：低值上升，x≈1330 处竖直点列（0.05→-0.52），x≈1670 处跃升至 ≈40 后缓升
  series(943.5, 298.5, ((0, -4.31), (0.34, -1.73), (0.68, -1.39), (1.0, -1.12)), cThH)
  vcol(943.5, 298.5, 1.34, -0.52, 0.05, 10, cThH)
  series(943.5, 298.5, ((1.68, 1.6), (2.01, 1.7), (2.35, 1.76), (2.68, 1.82), (3.02, 1.86), (3.35, 1.91), (3.7, 1.96), (4.03, 1.99), (4.36, 2.02), (4.71, 2.08), (5.02, 2.1), (5.38, 2.13), (5.71, 2.14), (6.03, 2.18), (6.36, 2.19), (6.7, 2.22), (7.04, 2.24), (7.37, 2.27), (7.7, 2.28), (8.04, 2.3), (8.37, 2.3), (8.71, 2.33), (9.05, 2.35), (9.41, 2.39), (9.71, 2.41), (10.06, 2.41)), cThH)
  // Tp/P：由 ≈1.3e-3 上升，x≈1330 处竖直点列（0.80→1.42），x≈1670 跃升至 ≈230 后缓降
  series(943.5, 298.5, ((0, -2.89), (0.34, -0.32), (0.68, 0.01), (1.0, 0.25)), cTpP)
  vcol(943.5, 298.5, 1.34, 0.80, 1.42, 11, cTpP)
  series(943.5, 298.5, ((1.67, 2.36), (2.0, 2.35), (2.36, 2.34), (2.68, 2.29), (3.02, 2.23), (3.34, 2.17), (3.7, 2.12), (4.03, 2.04), (4.36, 1.98), (4.7, 1.88), (5.02, 1.81), (5.37, 1.72), (5.69, 1.62), (6.03, 1.52), (6.36, 1.41), (6.7, 1.3), (7.04, 1.2), (7.37, 1.07), (7.7, 0.97), (8.04, 0.84), (8.38, 0.73), (8.71, 0.61), (9.05, 0.5), (9.39, 0.38), (9.71, 0.27), (10.05, 0.16)), cTpP)

  // 纵轴标题（左列）与横轴标题
  draw.content(P(15, 419), text(size: 5.8pt, weight: "bold", rotate(-90deg, reflow: true, [P、H 与污染物浓度])), anchor: "center")
  draw.content(P(448, 712), text(size: 9pt, [环境中的污染物浓度]), anchor: "center")
  draw.content(P(1287, 712), text(size: 9pt, [环境中的污染物浓度]), anchor: "center")
})
