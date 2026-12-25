// ─────────────────────────────────────────────────────────────────────────────
// 图 21.3  不同宿主质量下宿主 H 与比值 Th/H 的长期动态（对数纵轴）
//   2×2 子图，纵轴 log10 刻度 1e+03 / 1e+01 / 1e-01 / 1e-03（每 2 个数量级一档），
//   横轴时间/年龄 0–10；标题：Host mass 0.01 / 0.05 / 0.25 / 1.25 kg。
//   曲线：H 绿、Th/H 黄；x=0 处的黄色空心圆为不同初始比值起点。
//   数据由原图逐像素量取后换算为 (时间, log10 值)。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 9.24cm, margin: 0pt)
#set text(font: "Arial", size: 7.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 1191
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cH = rgb("#76c410")   // H：宿主
#let cTh = rgb("#f3e021")  // Th/H：寄生虫生物量/宿主比

// 坐标换算：x 每单位 69.5px（x=0 在 104.5/945.5px）；y 每数量级 50.25px（1e3 在 217.5/773.5px）
#let XSTEP = 69.5
#let YSTEP = 50.25

// 折线：pts 为 (时间, log10 值)
#let curve(pts, xz, yz, col) = {
  let xy = pts.map(p => P(xz + XSTEP * p.at(0), yz - YSTEP * (p.at(1) - 3.0)))
  draw.line(..xy, stroke: (paint: col, thickness: 2.2pt, join: "round", cap: "round"))
}

// 空心圆起点
#let hollow(x, y, col) = draw.circle(P(x, y), radius: 5.6 * u, fill: white, stroke: (paint: col, thickness: 1.7pt))

// 子图框架 + 刻度 + 标题
#let panel(x0, x1, y0, y1, xz, yz, title, curves, circles) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.1pt))
  // 横轴刻度 0,2,4,6,8,10
  for k in range(0, 6) {
    let tx = xz + XSTEP * 2 * k
    draw.line(P(tx, y1), P(tx, y1 + 11), stroke: 1.1pt)
    draw.content(P(tx, y1 + 32), text(size: 7.6pt, weight: "bold", str(2 * k)), anchor: "center")
  }
  // 纵轴刻度与标签（四档均标注）
  for k in range(0, 4) {
    let ty = yz + YSTEP * 2 * k
    draw.line(P(x0, ty), P(x0 - 11, ty), stroke: 1.1pt)
    let lab = (["1e+03"], ["1e+01"], ["1e-01"], ["1e-03"]).at(k)
    draw.content(P(x0 - 26, ty), text(size: 5.6pt, weight: "bold", rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  // 标题（上排 y≈165，下排 y≈720）
  draw.content(P((x0 + x1) / 2, if y0 > 600 { 718 } else { 165 }), text(size: 11.5pt, weight: "bold", title), anchor: "center")
  // 曲线
  for key in ("H", "Th") {
    if key in curves { curve(curves.at(key), xz, yz, if key == "H" { cH } else { cTh }) }
  }
  // 黄色空心圆
  for c in circles { hollow(c.at(0), c.at(1), cTh) }
}

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -9.24cm), fill: white, stroke: none)

  // ── 顶部图例：H（绿）、Th/H（黄）──
  draw.rect(P(639, 4), P(1066, 101), fill: white, stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(680, 52), P(754, 52), stroke: (paint: cH, thickness: 2.4pt, cap: "round"))
  draw.content(P(782, 52), text(size: 8.2pt, weight: "bold", [H]), anchor: "center")
  draw.line(P(822, 52), P(896, 52), stroke: (paint: cTh, thickness: 2.4pt, cap: "round"))
  draw.content(P(948, 52), text(size: 8.2pt, weight: "bold", [Th/H]), anchor: "center")

  // ── 子图数据 ──
  // 左上 0.01 kg：H 位于顶部（≈1e3 以上），Th/H 升至 ≈0.2
  let dTL = (
    "H": ((0, 3.17), (10, 3.17)),
    "Th": ((0, -1.61), (0.04, -1.26), (0.11, -0.97), (0.17, -0.81), (0.24, -0.72), (0.35, -0.71), (0.42, -0.67), (1.13, -0.67), (1.2, -0.71), (10, -0.7)),
  )
  // 右上 0.05 kg：H 略降至 ≈600，Th/H 升至 ≈1.3
  let dTR = (
    "H": ((0, 2.94), (0.32, 2.83), (0.54, 2.83), (0.61, 2.8), (1.29, 2.8), (1.39, 2.76), (10, 2.77)),
    "Th": ((0, -0.98), (0.01, -0.57), (0.04, -0.62), (0.09, -0.28), (0.17, -0.07), (0.28, 0.05), (0.41, 0.1), (0.57, 0.1), (0.64, 0.14), (1.4, 0.14), (1.47, 0.1), (10, 0.12)),
  )
  // 左下 0.25 kg：H 由 ≈300 降至 ≈200，Th/H 升至 ≈10
  let dBL = (
    "H": ((0, 2.48), (0.04, 2.48), (0.27, 2.42), (0.4, 2.42), (0.5, 2.38), (0.74, 2.38), (0.81, 2.35), (1.32, 2.35), (1.37, 2.31), (10, 2.31)),
    "Th": ((0, -0.58), (0.01, 0.14), (0.04, 0.1), (0.11, 0.45), (0.17, 0.64), (0.27, 0.8), (0.35, 0.87), (0.57, 0.95), (0.68, 0.95), (0.8, 0.99), (10, 0.99)),
  )
  // 右下 1.25 kg：H 由 ≈100 降至 ≈30（在 x≈1.2 处下降），Th/H 升至 ≈55 并超过 H
  let dBR = (
    "H": ((0, 2.0), (0.05, 1.98), (0.17, 1.98), (0.22, 1.94), (0.32, 1.94), (0.45, 1.9), (0.67, 1.92), (0.7, 1.9), (1.01, 1.9), (1.22, 1.64), (2.04, 1.61), (2.08, 1.57), (4.15, 1.54), (4.17, 1.52), (10, 1.5)),
    "Th": ((0, 0.37), (0.02, 0.8), (0.04, 0.76), (0.12, 1.2), (0.17, 1.33), (0.24, 1.46), (0.32, 1.56), (0.53, 1.68), (0.74, 1.74), (0.93, 1.74), (1.0, 1.78), (1.19, 1.76), (2.02, 1.77), (2.11, 1.74), (8.97, 1.74), (9.04, 1.7), (10, 1.7)),
  )

  // ── 各子图 x=0 处黄色空心圆（竖直排列的不同初始比值起点）──
  let mkCircles(x, ylow, n) = range(0, n).map(i => (x, ylow - i * 7.0))
  let circlesTL = mkCircles(97, 444, 8)
  let circlesTR = mkCircles(938, 426, 8)
  let circlesBL = mkCircles(97, 956, 8)
  let circlesBR = mkCircles(938, 917, 8)

  panel(76, 831, 204, 533, 104.5, 217.5, [宿主质量：0.01 kg], dTL, circlesTL)
  panel(915, 1670, 204, 533, 945.5, 217.5, [宿主质量：0.05 kg], dTR, circlesTR)
  panel(76, 831, 757, 1086, 104.5, 773.5, [宿主质量：0.25 kg], dBL, circlesBL)
  panel(915, 1670, 757, 1086, 945.5, 773.5, [宿主质量：1.25 kg], dBR, circlesBR)

  // 纵轴标题（左列）与横轴标题（两列各一处、上下两行）
  draw.content(P(17, 370), text(size: 5.8pt, weight: "bold", rotate(-90deg, reflow: true, [H, P, W])), anchor: "center")
  draw.content(P(17, 930), text(size: 5.8pt, weight: "bold", rotate(-90deg, reflow: true, [H, P, W])), anchor: "center")
  draw.content(P(452, 613), text(size: 8.2pt, weight: "bold", [时间/年龄]), anchor: "center")
  draw.content(P(1293, 613), text(size: 8.2pt, weight: "bold", [时间/年龄]), anchor: "center")
  draw.content(P(452, 1167), text(size: 8.2pt, weight: "bold", [时间/年龄]), anchor: "center")
  draw.content(P(1293, 1167), text(size: 8.2pt, weight: "bold", [时间/年龄]), anchor: "center")
})
