// =====================================================================
// 图 4.52 —— (a) 逆有效反应速率与逆比传质面积的关系（四种表面活性剂浓度）；
//            (b) 传质系数随表面活性剂浓度的变化（对数横轴，含 CMC 标线）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_52.png（1061×435 px）
//
// 绘制约定：坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到
// 画布坐标（cm，y 向上）；数据点由原图标记中心量取。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1061 : 435，宽 20 cm
#let W = 1061
#let H = 435
#let u = 20 / W
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.6pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-red   = rgb("#ED1C24")
#let c-green = rgb("#89C763")
#let c-blue  = rgb("#0EAEE5")
#let c-ink   = rgb("#221F20")
#let c-grid  = rgb("#BBBDC0")

#let frame-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 0.9pt)
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.8pt)
#let tick-text(body) = text(size: 10.1pt, fill: c-ink, body)
#let axis-title(body) = text(size: 10.5pt, fill: c-ink, body)
#let leg-text(body) = text(size: 11pt, fill: c-ink, body)

// 旋转文字：reflow 使排版盒按旋转后尺寸计算
#let rot-text(body, ang) = rotate(ang, reflow: true, body)

// ---------------------------------------------------------------------
// 面板 (a)：绘图区 x 118..510、y 20..359；横轴 0..0.0008，纵轴 0..200
// ---------------------------------------------------------------------
#let pa = (l: 118.0, r: 510.0, t: 20.0, b: 359.0)
#let ax(v) = pa.l + v / 0.0008 * (pa.r - pa.l)
#let ay(v) = pa.b - v / 200 * (pa.b - pa.t)

// 面板 (b)：绘图区 x 610..1033.5、y 20..359；横轴对数 1..1000，纵轴 0..7
#let pb = (l: 610.0, r: 1033.5, t: 20.0, b: 359.0)
#let bx(v) = pb.l + calc.log(v, base: 10) * (pb.r - pb.l) / 3
#let by(v) = pb.b - v / 7 * (pb.b - pb.t)

// ---------------------------------------------------------------------
// 数据标记
// ---------------------------------------------------------------------
#let sq-mk(x, y, col, r: 6.5) = draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: none)
#let circle-mk(x, y, col, r: 6.5) = draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
#let diamond-mk(x, y, col, r: 8) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: col, stroke: none)
#let triangle-mk(x, y, col, r: 7.5) = draw.line(
  P(x, y - r), P(x + r, y + r * 0.9), P(x - r, y + r * 0.9), close: true, fill: col, stroke: none)

// 由数据坐标列表画散点；kind 取 "sq" / "tri" / "circ" / "dia"
#let series(pts, col, kind) = {
  for (xv, yv) in pts {
    let (x, y) = (ax(xv), ay(yv))
    if kind == "sq" { sq-mk(x, y, col) }
    else if kind == "tri" { triangle-mk(x, y, col) }
    else if kind == "circ" { circle-mk(x, y, col) }
    else { diamond-mk(x, y, col) }
  }
}

// ---------------------------------------------------------------------
// 面板 (a) 数据（单位：m、s）
// ---------------------------------------------------------------------
#let black-pts = ((0.000310, 149.9), (0.000353, 170.5), (0.000411, 171.9), (0.000495, 183.1))
#let red-pts   = ((0.000343, 113.4), (0.000393, 124.3), (0.000476, 143.0), (0.000618, 170.5))
#let blue-pts  = ((0.000210, 89.9), (0.000232, 103.7), (0.000250, 115.0), (0.000292, 112.9))
#let green-pts = (
  (0.000120, 42.7), (0.000146, 54.9), (0.000138, 62.0),
  (0.000168, 64.7), (0.000190, 69.2), (0.000204, 83.0),
)

#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (20cm, -H * u * 1cm), fill: white, stroke: none)

  // ================= 面板 (a) =================
  // 网格
  for k in range(1, 4) {
    draw.line(P(ax(k * 0.0002), pa.t), P(ax(k * 0.0002), pa.b), stroke: grid-stroke)
  }
  for k in range(1, 10) {
    draw.line(P(pa.l, ay(k * 20)), P(pa.r, ay(k * 20)), stroke: grid-stroke)
  }
  // 拟合直线（先画线，再画数据点）
  draw.line(P(ax(0.000317), ay(156)), P(ax(0.000476), ay(179.4)), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  draw.line(P(ax(0.000337), ay(110.3)), P(ax(0.000618), ay(171)), stroke: stroke(paint: c-red, thickness: 1.5pt))
  draw.line(P(ax(0.000212), ay(95.8)), P(ax(0.000292), ay(115.8)), stroke: stroke(paint: c-blue, thickness: 1.5pt))
  draw.line(P(ax(0.000119), ay(45.6)), P(ax(0.000204), ay(80.5)), stroke: stroke(paint: c-green, thickness: 1.5pt))
  // 数据点
  series(black-pts, c-ink, "sq")
  series(red-pts, c-red, "tri")
  series(blue-pts, c-blue, "circ")
  series(green-pts, c-green, "dia")
  // 边框 + 刻度
  draw.rect(P(pa.l, pa.t), P(pa.r, pa.b), stroke: frame-stroke)
  for k in range(0, 5) {
    let x = ax(k * 0.0002)
    draw.line(P(x, pa.b), P(x, pa.b - 5), stroke: tick-stroke)
    draw.line(P(x, pa.t), P(x, pa.t + 5), stroke: tick-stroke)
  }
  for k in range(0, 11) {
    let y = ay(k * 20)
    draw.line(P(pa.l, y), P(pa.l + 5, y), stroke: tick-stroke)
    draw.line(P(pa.r, y), P(pa.r - 5, y), stroke: tick-stroke)
  }
  // 刻度文字
  for k in range(0, 5) {
    let label = if k == 0 { "0" } else { "0.000" + str(k * 2) }
    draw.content(P(ax(k * 0.0002), pa.b + 17), anchor: "center", tick-text(label))
  }
  for k in range(0, 11) {
    draw.content(P(pa.l - 10, ay(k * 20)), anchor: "east", tick-text(str(k * 20)))
  }
  // 轴标题
  draw.content(P(312, 399), anchor: "center", axis-title([Inverse specific transfer area 1/a [m]]))
  // 纵轴标题分两行（与原图一致）
  draw.content(P(20, 190), anchor: "center", rot-text(axis-title([Inverse effective reaction]), -90deg))
  draw.content(P(40, 190), anchor: "center", rot-text(axis-title([rate 1/$k_("eff")$ [s]]), -90deg))

  // 图例（圆角框，位于绘图区右下角）
  draw.rect(P(415, 167), P(507, 352), radius: 9 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(461, 184), anchor: "center", leg-text([c#sub("M24/70")]))
  draw.content(P(461, 203), anchor: "center", leg-text([\[mg L#super[-1]\]]))
  sq-mk(433, 237, c-ink)
  draw.content(P(456, 238), anchor: "west", leg-text("0"))
  triangle-mk(433, 267, c-red, r: 6.5)
  draw.content(P(456, 268), anchor: "west", leg-text("1"))
  circle-mk(433, 297, c-blue)
  draw.content(P(456, 298), anchor: "west", leg-text("100"))
  diamond-mk(433, 327, c-green, r: 6.5)
  draw.content(P(456, 328), anchor: "west", leg-text("1000"))

  // ================= 面板 (b) =================
  // 网格（对数横轴：10、100；纵轴每 1）
  for k in range(1, 3) {
    draw.line(P(bx(calc.pow(10, k)), pb.t), P(bx(calc.pow(10, k)), pb.b), stroke: grid-stroke)
  }
  for k in range(1, 7) {
    draw.line(P(pb.l, by(k)), P(pb.r, by(k)), stroke: grid-stroke)
  }
  // 无表面活性剂时的 kL 参考虚线（y = 6.15）
  draw.line(P(pb.l, by(6.15)), P(pb.r, by(6.15)),
    stroke: (paint: c-ink, thickness: 1.5pt, dash: (array: (12pt, 8pt), phase: 0pt)))
  // CMC 竖直红色虚线（x ≈ 39.3 mg/L）
  draw.line(P(bx(39.3), pb.t), P(bx(39.3), pb.b),
    stroke: (paint: c-red, thickness: 1.4pt, dash: (array: (8pt, 6pt), phase: 0pt)))
  // 数据点（黑色菱形）
  diamond-mk(bx(1), by(4.68), c-ink, r: 7.5)
  diamond-mk(bx(100), by(4.12), c-ink, r: 7.5)
  diamond-mk(bx(1000), by(2.77), c-ink, r: 7.5)
  // 边框 + 刻度
  draw.rect(P(pb.l, pb.t), P(pb.r, pb.b), stroke: frame-stroke)
  for k in range(0, 4) {
    let x = bx(calc.pow(10, k))
    draw.line(P(x, pb.b), P(x, pb.b - 5), stroke: tick-stroke)
    draw.line(P(x, pb.t), P(x, pb.t + 5), stroke: tick-stroke)
  }
  for k in range(0, 8) {
    let y = by(k)
    draw.line(P(pb.l, y), P(pb.l + 5, y), stroke: tick-stroke)
    draw.line(P(pb.r, y), P(pb.r - 5, y), stroke: tick-stroke)
  }
  // 刻度文字
  for k in range(0,4) {
    draw.content(P(bx(calc.pow(10, k)), pb.b + 17), anchor: "center", tick-text(str(calc.pow(10, k))))
  }
  for k in range(0, 8) {
    draw.content(P(pb.l - 10, by(k)), anchor: "east", tick-text(str(k)))
  }
  // 轴标题
  draw.content(P(822, 409), anchor: "center", axis-title([Surfactant concentration c#sub("M24/70") [mg L#super[-1]]]))
  // 纵轴标题分两行（与原图一致）
  draw.content(P(540, 190), anchor: "center", rot-text(axis-title([Mass transfer coefficient]), -90deg))
  draw.content(P(560, 190), anchor: "center", rot-text(axis-title([$k_L times 10^(-6)$ [m s#super[-1]]]), -90deg))
  // 参考线说明（k_L 上方）与 CMC 竖排文字
  draw.content(P(930, 47), anchor: "center", text(size: 11pt, fill: c-ink, [$k_L$ without surfactant]))
  draw.content(P(818, 105), anchor: "center", rot-text(text(size: 10.6pt, fill: rgb("#555555"), "CMC"), -90deg))

  // 体系说明方框（左下）
  draw.rect(P(621, 161), P(814, 354), radius: 12 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  let lines = (
    ("water /1-dodecene", 185),
    ("NaOH", 209),
    ("benzoyl chloride", 232),
    ([n#sub("NaOH")/n#sub("BzCl") = 10], 262),
    ([φ#sub("org") = 1 - 3 %], 287),
    ([T = 25 °C], 310),
    ("n = 900 rpm", 335),
  )
  for (body, y) in lines {
    draw.content(P(637, y), anchor: "west", text(size: 11pt, fill: c-ink, body))
  }
})
