// 图 14.1：皇家学会各刊订阅量 1963—1972（销售团队绘制的坐标纸手绘折线图）。
// 重绘：坐标纸网格 + 4 条订阅量折线（PROCS. A / PROCS. B / TRANS. A / TRANS. B）+ 手写体标题与标注。
// 坐标沿用原图像素（1417 × 1964，左上原点、y 向下），便于逐点对照。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1964 / 1417
#let u = W / 1417
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 配色（自原图取样）
#let ink = rgb("#24231f")
#let paper = rgb("#f8f6e9")
#let grid-fine = rgb("#e6e3d2")
#let grid-major = rgb("#d2cebb")

// 坐标映射：1963..1972 → x=127.5..1306.9；0..2500 → y=1912..264
#let X(yr) = 127.5 + (yr - 1963) * 131.05
#let Y(v) = 1912 - v * 0.65925

// 各刊逐年的订阅量（由原图折线顶点像素量取）
#let procs-a = (2294, 2392, 2494, 2501, 2544, 2465, 2394, 2488, 2494, 2432)
#let procs-b = (1380, 1440, 1482, 1534, 1579, 1567, 1619, 1652, 1716, 1700)
#let trans-a = (893, 981, 995, 909, 940, 954, 1024, 1033, 1013, 987)
#let trans-b = (586, 595, 582, 614, 626, 658, 687, 683, 681, 717)

// 生成折线路径
#let path(vals) = {
  let pts = ()
  for (i, v) in vals.enumerate() { pts.push(P(X(1963 + i), Y(v))) }
  pts
}

// 绘图区范围
#let gx0 = 0.0
#let gx1 = 1417.0
#let gy0 = 0.0
#let gy1 = 1964.0

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), fill: ink, lang: "en")
#context canvas({
  // 白色/米色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1417, 1964), fill: paper, stroke: none)

  // ---------- 坐标纸网格 ----------
  let step = 6.5
  let major = 32.5
  let nx = calc.floor((gx1 - gx0) / step)
  for i in range(0, nx + 1) {
    let x = gx0 + i * step
    let is-major = calc.rem(i, 5) == 0
    draw.line(P(x, gy0), P(x, gy1), stroke: (paint: if is-major { grid-major } else { grid-fine }, thickness: if is-major { 0.55pt } else { 0.3pt }))
  }
  let ny = calc.floor((gy1 - gy0) / step)
  for i in range(0, ny + 1) {
    let y = gy0 + i * step
    let is-major = calc.rem(i, 5) == 0
    draw.line(P(gx0, y), P(gx1, y), stroke: (paint: if is-major { grid-major } else { grid-fine }, thickness: if is-major { 0.55pt } else { 0.3pt }))
  }

  // ---------- 坐标轴 ----------
  // 纵轴（左）与横轴（底）
  draw.line(P(121, 58), P(121, 1907), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(121, 1907), P(1310, 1907), stroke: (paint: ink, thickness: 1.1pt))

  // ---------- 标题 ----------
  draw.content(P(121, 14), text(size: 11.8pt, weight: "bold")[订阅量], anchor: "north-west")
  draw.content(P(730, 17), text(size: 11.8pt, weight: "bold")[1963 – 1972], anchor: "north")
  draw.content(P(1381, 24), text(size: 9.6pt, weight: "bold")[附录 A], anchor: "north-east")
  // 标题下划线
  draw.line(P(121, 56), P(477, 56), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(614, 56), P(846, 56), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(1258, 56), P(1381, 56), stroke: (paint: ink, thickness: 1.0pt))

  // ---------- 纵轴刻度数字 ----------
  for (v, yy) in ((2500, 265.5), (2000, 594), (1500, 924), (1000, 1252), (500, 1584)) {
    draw.content(P(115, yy), text(size: 9.4pt)[#v], anchor: "east")
  }

  // ---------- 横轴年份 ----------
  let ylabels = ("1963", "64", "65", "66", "67", "68", "69", "70", "71", "72")
  for (i, t) in ylabels.enumerate() {
    draw.content(P(X(1963 + i), 1927), text(size: 8.4pt)[#t], anchor: "north")
  }

  // ---------- 四条订阅量折线 ----------
  for vals in (procs-a, procs-b, trans-a, trans-b) {
    draw.line(..path(vals), stroke: (paint: ink, thickness: 1.25pt))
  }

  // ---------- 曲线标注（带下划线） ----------
  let clabel(y, s, w) = {
    draw.content(P(130, y - 3), text(size: 11.8pt, weight: "bold")[#s], anchor: "north-west")
    draw.line(P(130, y + 34), P(130 + w, y + 34), stroke: (paint: ink, thickness: 1.2pt))
  }
  clabel(421, [《会刊》A], 220)
  clabel(1029, [《会刊》B], 220)
  clabel(1364, [《汇刊》A], 220)
  clabel(1569, [《汇刊》B], 220)
})
