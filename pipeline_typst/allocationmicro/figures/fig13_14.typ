// =====================================================================
// 图 13.14 —— 1984—2014 年美国经济利润占总收入份额（CeTZ 重绘）
// 原图：pipeline_typst/allocationmicro/figures/fig13_14.png（722×722 px）
// 纵轴：经济利润份额（0.00—0.15，顶部至约 0.188）；横轴：年份（1985—2014）。
// 其余份额为工资份额；蓝色折线带实心圆点标记。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 722
#let H = 722
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#let cblue = rgb("#2f6fb5")

#canvas({
  bg(W, H, u)
  let x0 = 128
  let x1 = 707
  let y0 = 10
  let y1 = 623
  // 实际数据 0 在 y=600，顶部框对应约 0.188
  let yZero = 600
  let yScale = 157.0 / 0.05
  let X(year) = x0 + (year - 1985) / (2014 - 1985) * (x1 - x0)
  let Y(v) = yZero - v * yScale

  // 网格与刻度（0.00、0.05、0.10、0.15）
  for v in (0.0, 0.05, 0.10, 0.15) {
    draw.line(P(x0, Y(v), u), P(x1, Y(v), u), stroke: (paint: rgb("#dddddd"), thickness: lw(0.9, u)))
    draw.line(P(x0 - 6 * u, Y(v), u), P(x0, Y(v), u), stroke: (paint: ink, thickness: lw(1.0, u)))
    let lab = if v == 0.0 { "0.00" } else if v == 0.05 { "0.05" } else if v == 0.10 { "0.10" } else { "0.15" }
    draw.content(P(x0 - 14, Y(v), u), anchor: "east", text(font: pfont, size: 11pt)[#lab])
  }
  // 年份刻度与竖直网格
  for yr in (1990, 2000, 2010) {
    draw.line(P(X(yr), y0, u), P(X(yr), y1, u), stroke: (paint: rgb("#dddddd"), thickness: lw(0.9, u)))
    draw.line(P(X(yr), y1, u), P(X(yr), y1 + 6 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(X(yr), y1 + 20, u), anchor: "center", text(font: pfont, size: 11pt)[#yr])
  }
  // 坐标框
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.1, u)))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 48, u), anchor: "center", text(font: pfont, size: 14pt)[年份])
  draw.content(P(42, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 14pt)[经济利润份额]))

  // 年度数据（1985—2014，共 30 点）
  let data = (0.050, 0.010, 0.002, 0.048, 0.055, 0.052, 0.060, 0.042, 0.048, 0.074,
              0.082, 0.093, 0.092, 0.078, 0.070, 0.078, 0.052, 0.032, 0.035, 0.055,
              0.079, 0.120, 0.166, 0.160, 0.150, 0.128, 0.122, 0.116, 0.168, 0.150)
  let pts = ()
  for (i, v) in data.enumerate() {
    pts.push((X(1985 + i), Y(v)))
  }
  draw.line(..tr(pts, u), stroke: (paint: cblue, thickness: lw(1.5, u)))
  for p in pts {
    draw.circle(P(p.at(0), p.at(1), u), radius: 2.8 * u, fill: cblue, stroke: none)
  }
})
