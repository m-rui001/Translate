// ─────────────────────────────────────────────────────────────────────────────
// 图 21.5  不同环境污染物浓度下各比值/变量的稳态（离散点图，a–d 四个子图）
//   a、b：宿主质量 0.05 kg；c、d：宿主质量 0.25 kg。
//   横轴：Pollutant concentration in environment（0–10000，刻度间隔 2000）；
//   纵轴：P, H, and Pollutant Concs（log10 刻度 1e+01 / 1e-01 / 1e-03 / 1e-05）。
//   图例：H/K（蓝）、P/H（红）、Th/H（绿）、Tp/P（橙）。每列空心圆为对应污染物浓度下的平衡值；
//   x=0 处的 H/K、P/H 点与其余点采用同一读数方式，按原图像素量取。
//   a/c 中仅 x=0 处有红色 P/H 点；b 中 Th/H 自 1000 起有数据，d 中 Th/H 自 200 起有数据。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 10.55cm, margin: 0pt)
#set text(font: "Arial", size: 7.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 1312
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 图例与数据颜色（原图取色）
#let cHK = rgb("#4a51aa")
#let cPH = rgb("#d92e1c")
#let cThH = rgb("#77c310")
#let cTpP = rgb("#f4a411")
#let cOf = (HK: cHK, PH: cPH, ThH: cThH, TpP: cTpP)

// 坐标换算：x 轴每 1000 单位 69.5px（0 在 105.5/942.5/947.5px）；y 每数量级 51.3px（1e+01 在 286.5/911px）
#let XSTEP = 69.5
#let YSTEP = 51.3

// 单个空心圆点（数据标记）
#let dot(x, y, col) = draw.circle(P(x, y), radius: 4.8 * u, fill: white, stroke: (paint: col, thickness: 1.2pt))

// 画一条点列：logv 为从 x=0 起等间距（10000/30）的 log10 值；i0 为首个点的序号
#let series(xz, yz, logv, col, i0: 0) = {
  for k in range(0, logv.len()) {
    let x = xz + XSTEP * ((i0 + k) * 10000.0 / 30.0) / 1000.0
    let y = yz - YSTEP * (logv.at(k) - 1.0)
    dot(x, y, col)
  }
}

// 水平恒定序列（31 个点）
#let flat(xz, yz, v, col, n: 31) = series(xz, yz, (range(0, n).map(i => v)), col)

// 空心圆点列（x=0 单点）
#let single(xz, yz, xval, v, col) = dot(xz + XSTEP * xval / 1000.0, yz - YSTEP * (v - 1.0), col)

// 子图框架：边框、x/y 刻度与标签
#let frame(x0, x1, y0, y1, xz, yz) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.4pt))
  // 横轴刻度 0, 2000, ..., 10000 及标签
  for k in range(0, 6) {
    let tx = xz + XSTEP * 2 * k
    draw.line(P(tx, y1), P(tx, y1 + 12), stroke: 1.3pt)
    draw.content(P(tx, y1 + 30), text(size: 5.8pt, weight: "bold", str(2000 * k)), anchor: "center")
  }
  // 纵轴四档刻度与旋转标签
  for k in range(0, 4) {
    let ty = yz + YSTEP * 2 * k
    draw.line(P(x0, ty), P(x0 - 11, ty), stroke: 1.3pt)
    let lab = (["1e+01"], ["1e-01"], ["1e-03"], ["1e-05"]).at(k)
    draw.content(P(x0 - 29, ty), text(size: 5.6pt, weight: "bold", rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -10.55cm), fill: white, stroke: none)

  // ── 顶部图例框：H/K、P/H、Th/H、Tp/P ──
  draw.rect(P(451, 5), P(1231, 101), fill: white, stroke: (paint: black, thickness: 1.4pt))
  let leg(a, b, col, txt, tx) = {
    draw.line(P(a, 52), P(b, 52), stroke: (paint: col, thickness: 2.8pt, cap: "round"))
    draw.content(P(tx, 52), text(size: 9pt, weight: "bold", txt), anchor: "center")
  }
  leg(497, 569, cHK, [H/K], 611)
  leg(671, 743, cPH, [P/H], 777)
  leg(840, 912, cThH, [Th/H], 964)
  leg(1023, 1096, cTpP, [Tp/P], 1146)

  // ── 四幅子图框架与面板字母、标题 ──
  frame(76, 829, 218, 611, 105.5, 286.5)
  frame(913, 1666, 218, 611, 942.5, 286.5)
  frame(76, 829, 842, 1235, 105.5, 911.0)
  frame(913, 1666, 842, 1235, 947.5, 911.0)
  draw.content(P(98, 180), text(size: 16pt, weight: "bold", [a]), anchor: "center")
  draw.content(P(939, 180), text(size: 16pt, weight: "bold", [b]), anchor: "center")
  draw.content(P(97, 805), text(size: 16pt, weight: "bold", [c]), anchor: "center")
  draw.content(P(939, 805), text(size: 16pt, weight: "bold", [d]), anchor: "center")
  draw.content(P(455, 180), text(size: 12pt, weight: "bold", [宿主质量：0.05 kg]), anchor: "center")
  draw.content(P(1296, 180), text(size: 12pt, weight: "bold", [宿主质量：0.05 kg]), anchor: "center")
  draw.content(P(453, 805), text(size: 12pt, weight: "bold", [宿主质量：0.25 kg]), anchor: "center")
  draw.content(P(1294, 805), text(size: 12pt, weight: "bold", [宿主质量：0.25 kg]), anchor: "center")

  // ── 子图 a：0.05 kg（H/K 平、P/H 仅在 0 处、Th/H 上升）──
  flat(105.5, 286.5, -0.15, cHK)
  single(105.5, 286.5, 0, -4.0, cPH)
  series(105.5, 286.5, (-3.19, -0.66, -0.35, -0.2, -0.05, 0.04, 0.11, 0.19, 0.24, 0.3, 0.35, 0.36, 0.42, 0.45, 0.48, 0.51, 0.54, 0.58, 0.59, 0.62, 0.65, 0.67, 0.68, 0.7, 0.71, 0.74, 0.75, 0.77, 0.78, 0.8, 0.81), cThH)

  // ── 子图 b：0.05 kg（H/K、P/H 平，Th/H 自 1000 起，Tp/P 上升并与 H/K 相交）──
  flat(942.5, 286.5, -0.72, cHK)
  flat(942.5, 286.5, 0.57, cPH)
  series(942.5, 286.5, (-5.22, -5.12, -5.03, -4.95, -4.9, -4.83, -4.77, -4.73, -4.69, -4.65, -4.62, -4.59, -4.56, -4.53, -4.5, -4.48, -4.46, -4.44, -4.41, -4.4, -4.38, -4.34, -4.33, -4.32, -4.3, -4.28, -4.27, -4.26), cThH, i0: 3)
  series(942.5, 286.5, (-4.48, -1.96, -1.65, -1.48, -1.35, -1.26, -1.18, -1.1, -1.06, -0.99, -0.96, -0.92, -0.88, -0.85, -0.82, -0.79, -0.76, -0.72, -0.69, -0.68, -0.64, -0.63, -0.62, -0.6, -0.57, -0.56, -0.54, -0.52, -0.5, -0.5, -0.48), cTpP)

  // ── 子图 c：0.25 kg（H/K 缓慢下降、P/H 仅在 0 处、Th/H 上升至 ≈40）──
  series(105.5, 911.0, (-0.16, -0.18, -0.17, -0.18, -0.19, -0.19, -0.19, -0.19, -0.21, -0.21, -0.21, -0.22, -0.23, -0.22, -0.24, -0.24, -0.24, -0.25, -0.25, -0.25, -0.27, -0.28, -0.27, -0.29, -0.28, -0.29, -0.3, -0.3, -0.3, -0.31, -0.31), cHK)
  single(105.5, 911.0, 0, -4.03, cPH)
  series(105.5, 911.0, (-2.4, 0.14, 0.43, 0.62, 0.76, 0.83, 0.91, 0.98, 1.04, 1.07, 1.10, 1.14, 1.2, 1.26, 1.28, 1.29, 1.31, 1.35, 1.37, 1.4, 1.41, 1.43, 1.47, 1.47, 1.49, 1.51, 1.52, 1.54, 1.55, 1.57, 1.58), cThH)

  // ── 子图 d：0.25 kg（H/K、P/H 平；Th/H 自 200 起；Tp/P 上升并与 P/H 接近）──
  flat(947.5, 911.0, -1.49, cHK)
  flat(947.5, 911.0, 0.75, cPH)
  series(947.5, 911.0, (-3.79, -3.49, -3.32, -3.2, -3.08, -3.01, -2.94, -2.89, -2.85, -2.8, -2.76, -2.71, -2.68, -2.65, -2.61, -2.58, -2.55, -2.54, -2.51, -2.5, -2.47, -2.45, -2.44, -2.42, -2.39, -2.37, -2.36, -2.34, -2.33, -2.31), cThH, i0: 1)
  series(947.5, 911.0, (-3.68, -1.15, -0.86, -0.68, -0.55, -0.45, -0.37, -0.32, -0.25, -0.2, -0.16, -0.11, -0.08, -0.04, 0.0, 0.03, 0.06, 0.07, 0.1, 0.13, 0.15, 0.17, 0.2, 0.21, 0.23, 0.24, 0.27, 0.28, 0.31, 0.32, 0.33), cTpP)

  // 纵轴标题（左右两列各一处、上下两行）与横轴标题
  let ytitle(x, y) = draw.content(P(x, y), text(size: 5.8pt, weight: "bold", rotate(-90deg, reflow: true, [P、H 与污染物浓度])), anchor: "center")
  ytitle(16, 414)
  ytitle(16, 1038)
  draw.content(P(447, 684), text(size: 9pt, [环境中的污染物浓度]), anchor: "center")
  draw.content(P(1286, 684), text(size: 9pt, [环境中的污染物浓度]), anchor: "center")
  draw.content(P(447, 1308), text(size: 8.5pt, [环境中的污染物浓度]), anchor: "center")
  draw.content(P(1286, 1308), text(size: 8.5pt, [环境中的污染物浓度]), anchor: "center")
})
