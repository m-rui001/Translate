// =====================================================================
// 图 10.23 —— tRNA 基因簇的组织与方向（CeTZ 手工重绘）
// 原图：fig_10.23.png（1114×251 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1114
#let H = 251
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#2A2AE8")
#let lblue = rgb("#8A8AF0")
// 单个基因块（蓝→浅蓝渐变观感）
#let gene(cx) = {
  draw.rect(P(cx - 19, 114), P(cx + 19, 141), fill: lblue, stroke: none)
  draw.rect(P(cx - 19, 114), P(cx + 19, 127), fill: rgb("#4A4AF0"), stroke: none)
}
// 基因名 + 方向箭头
#let orf(cx, name, dir) = {
  draw.content(P(cx, 172), text(size: 7.81pt, weight: "bold", fill: ink, name), anchor: "center")
  let x0 = cx - 30
  let x1 = cx + 30
  if dir > 0 {
    draw.line(P(x0, 212), P(x1, 212), stroke: 2.4pt)
    draw.line(P(x1 - 12, 205), P(x1, 212), P(x1 - 12, 219), stroke: 2.4pt)
  } else {
    draw.line(P(x0, 212), P(x1, 212), stroke: 2.4pt)
    draw.line(P(x0 + 12, 205), P(x0, 212), P(x0 + 12, 219), stroke: 2.4pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(556, 32), text(size: 10.82pt, weight: "bold", fill: ink)[tRNA基因的组织和定向], anchor: "center")
  // 上方 ~4kb 标尺
  draw.line(P(112, 82), P(1040, 82), stroke: 1.8pt)
  draw.line(P(124, 75), P(112, 82), P(124, 89), stroke: 1.8pt)
  draw.line(P(1028, 75), P(1040, 82), P(1028, 89), stroke: 1.8pt)
  draw.line(P(112, 55), P(112, 110), stroke: 1.8pt)
  draw.line(P(1040, 55), P(1040, 110), stroke: 1.8pt)
  draw.content(P(556, 74), text(size: 9.02pt, weight: "bold", fill: ink)[~4kb], anchor: "center")
  // DNA 双线（两端虚线）
  for y in (124, 141) {
    draw.line(P(10, y), P(118, y), stroke: 2.4pt)
    draw.line(P(190, y), P(1030, y), stroke: 2.4pt)
    draw.line(P(950, y), P(1100, y), stroke: 2.4pt)
  }
  // 8 个 tRNA 基因（方向与名称如下）
  for (cx, name, dir) in ((188, "Phe", -1), (258, "Tyr", 1), (410, "MetA", 1), (500, "MetB", 1), (640, "Asn", -1), (742, "Ala", -1), (810, "Leu", 1), (920, "Lys", 1)) {
    gene(cx)
    orf(cx, name, dir)
  }
})
