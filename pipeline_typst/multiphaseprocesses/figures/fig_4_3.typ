// =====================================================================
// 图 4.3 —— 搅拌转速对体积传质系数 k_L a 的影响（两个并列散点图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_3.png（1044×431 px）
//
//   (a) 1-dodecene / Decane / DMF / syngas，p = 19 bar，95 °C 与 105 °C 两组；
//   (b) Methanol / dodecane / hydrogen，T = 90 °C，15 bar 与 30 bar 两组（带误差棒）。
// 两个子图共用相同的纵轴范围 0.0–0.6（小数用逗号）与横轴 400–1000 rpm；
// 刻度、浅灰网格、图例框、数据点与误差棒均按原图像素位置重绘。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 20 / 1044
#set page(width: 20cm, height: 431 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt
#let ink = rgb("#1A1A1A")
#let gridc = rgb("#C8C8C8")
#let cyan = rgb("#12AFE0")
#let red = rgb("#E0201B")
#let grey = rgb("#7F7F7F")

// 数据点图元
#let marker(kind, x, y, col, size: 13) = {
  if kind == "circle" {
    draw.circle(P(x, y), radius: size / 2 * u, fill: col, stroke: stroke(paint: rgb("#555555"), thickness: lw(1.2)))
  } else if kind == "diamond" {
    let r = size / 2 * 1.25
    draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: col, stroke: stroke(paint: rgb("#555555"), thickness: lw(1.2)))
  } else {
    draw.circle(P(x, y), radius: size / 2 * u, fill: col, stroke: stroke(paint: rgb("#555555"), thickness: lw(1.2)))
  }
}

// 一个子图的坐标框架（width 为绘图区像素宽度）
#let frame(x0, x1, y0, y1) = {
  // 浅灰网格
  for v in (0.1, 0.2, 0.3, 0.4, 0.5) {
    let yy = y1 - v / 0.6 * (y1 - y0)
    draw.line(P(x0, yy), P(x1, yy), stroke: stroke(paint: gridc, thickness: lw(1.0)))
  }
  for n in (500, 600, 700, 800, 900) {
    let xx = x0 + (n - 400) / 600 * (x1 - x0)
    draw.line(P(xx, y0), P(xx, y1), stroke: stroke(paint: gridc, thickness: lw(1.0)))
  }
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: stroke(paint: ink, thickness: lw(1.8)))
  // 纵轴主/次刻度与标签（0,0 … 0,6，小数逗号）
  for k in range(0, 7) {
    let yy = y1 - k * 0.1 / 0.6 * (y1 - y0)
    draw.line(P(x0, yy), P(x0 - 7, yy), stroke: stroke(paint: ink, thickness: lw(1.4)))
    draw.content(P(x0 - 12, yy), text(size: 9pt, ("0,0", "0,1", "0,2", "0,3", "0,4", "0,5", "0,6").at(k)), anchor: "east")
  }
  for k in range(0, 31) {
    if calc.rem(k, 5) != 0 {
      let yy = y1 - k * 0.02 / 0.6 * (y1 - y0)
      draw.line(P(x0, yy), P(x0 - 4, yy), stroke: stroke(paint: ink, thickness: lw(1.0)))
    }
  }
  // 横轴主/次刻度与标签
  for n in range(400, 1001, step: 100) {
    let xx = x0 + (n - 400) / 600 * (x1 - x0)
    draw.line(P(xx, y1), P(xx, y1 + 7), stroke: stroke(paint: ink, thickness: lw(1.4)))
    draw.content(P(xx, y1 + 20), text(size: 9pt)[#n], anchor: "center")
  }
  for n in range(420, 1000, step: 20) {
    if calc.rem(n - 400, 100) != 0 {
      let xx = x0 + (n - 400) / 600 * (x1 - x0)
      draw.line(P(xx, y1), P(xx, y1 + 4), stroke: stroke(paint: ink, thickness: lw(1.0)))
    }
  }
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 50), text(size: 10pt, weight: "bold")[Stirring frequency n [rpm]], anchor: "center")
  draw.content(P(x0 - 64, (y0 + y1) / 2), box(width: 14pt, height: 200pt,
    align(center + horizon, rotate(-90deg, origin: center,
      box(width: 200pt, text(size: 9.5pt, weight: "bold")[Vol. mass transfer coefficient k#sub[L]a [s#super[-1]]])))), anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1044, 431), fill: white, stroke: none)

  // ================= (a) 左图 =================
  frame(97, 479, 24, 358)
  // 坐标映射
  let xa(n) = 97 + (n - 400) / 600 * 382
  let ya(v) = 358 - v / 0.6 * 334
  // 95 °C：青色圆点；105 °C：红色菱形
  for (n, v) in ((449, 0.011), (548, 0.023), (653, 0.090), (757, 0.310)) {
    marker("circle", xa(n), ya(v), cyan)
  }
  for (n, v) in ((449, 0.012), (548, 0.031), (653, 0.100), (757, 0.330)) {
    marker("diamond", xa(n), ya(v), red)
  }
  // 图例框
  draw.rect(P(103, 34), P(254, 238), radius: 8 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(2.2)))
  let lines-bold = ("1-dodecene", "Decane", "DMF", "syngas", "p = 19 bar")
  for (i, t) in lines-bold.enumerate() {
    draw.content(P(119, 52 + i * 22), text(size: 9.5pt, t), anchor: "west")
  }
  marker("circle", 126, 190, cyan, size: 12)
  draw.content(P(142, 190), text(size: 9.5pt)[95 °C], anchor: "west")
  marker("diamond", 126, 221, red, size: 12)
  draw.content(P(142, 221), text(size: 9.5pt)[105 °C], anchor: "west")

  // ================= (b) 右图 =================
  frame(610, 1010, 24, 358)
  let xb(n) = 610 + (n - 400) / 600 * 400
  let yb(v) = 358 - v / 0.6 * 334
  // 15 bar：灰色圆点（带误差棒）
  for (n, v, e) in ((511, 0.010, 0.0), (612, 0.125, 0.014), (808, 0.365, 0.015), (1007, 0.445, 0.019)) {
    let xx = xb(n)
    if e > 0 {
      draw.line(P(xx, yb(v - e)), P(xx, yb(v + e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
      draw.line(P(xx - 5, yb(v - e)), P(xx + 5, yb(v - e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
      draw.line(P(xx - 5, yb(v + e)), P(xx + 5, yb(v + e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
    }
    marker("circle", xx, yb(v), grey)
  }
  // 30 bar：红色菱形（带误差棒）
  for (n, v, e) in ((511, 0.014, 0.0), (612, 0.104, 0.015), (808, 0.395, 0.015), (1007, 0.526, 0.020)) {
    let xx = xb(n)
    if e > 0 {
      draw.line(P(xx, yb(v - e)), P(xx, yb(v + e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
      draw.line(P(xx - 5, yb(v - e)), P(xx + 5, yb(v - e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
      draw.line(P(xx - 5, yb(v + e)), P(xx + 5, yb(v + e)), stroke: stroke(paint: rgb("#333333"), thickness: lw(1.4)))
    }
    marker("diamond", xx, yb(v), red)
  }
  // 图例框
  draw.rect(P(609, 30), P(750, 196), radius: 8 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(2.2)))
  for (i, t) in ("Methanol", "dodecane", "hydrogen", "T = 90°C").enumerate() {
    draw.content(P(626, 48 + i * 22), text(size: 9.5pt, t), anchor: "west")
  }
  marker("circle", 630, 151, grey, size: 12)
  draw.content(P(645, 151), text(size: 9.5pt)[15 bar], anchor: "west")
  marker("diamond", 630, 180, red, size: 12)
  draw.content(P(645, 180), text(size: 9.5pt)[30 bar], anchor: "west")
})
