// =====================================================================
// 图 7.63 —— 不同方法类别的位置估计值（value estimation）
// 原图：figures/7.63.png（602×559 px）
// 纵轴：价值估计（0.1–0.4）；横轴：方法类别。
// 点/线标注：getter.setter、其他、静态、初始化程序。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.5
#let u = W / 602
#set page(width: W*1cm, height: 559 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#C07060")

#context canvas({
  draw.rect(P(0, 0), P(602, 559), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (150, 40, 540, 480)
  draw.line(P(300, y0), P(300, y1), stroke: 1pt + rgb("#666666"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt + rgb("#888888"))
  for (i, t) in ("0.1", "0.2", "0.3", "0.4").enumerate() {
    let y = y1 - (i + 1) * (y1 - y0) / 5
    draw.line(P(290, y), P(300, y), stroke: 1pt + K)
    draw.content(P(282, y), text(size: 9pt)[#t], anchor: "east")
  }
  draw.content(P(40, 260), text(rotate(-90deg, reflow: true)[价值估计]), anchor: "center")
  draw.content(P(400, 530), [方法], anchor: "center")
  // 四点（按原图近似）
  let pts = ((300, 0.40, "getter.setter", 0.0), (300, 0.36, "其他", 20.0), (300, 0.12, "静态", 0.0), (300, 0.09, "初始化程序", 20.0))
  for (px, v, lab, dx) in pts {
    let py = y1 - (v - 0.08) / 0.34 * (y1 - y0)
    draw.circle(P(px, py), radius: 5 * u, fill: RD, stroke: 0.6pt + rgb("#883322"))
    draw.content(P(px + 10 + dx, py - 4), text(size: 9pt)[#lab], anchor: "west")
  }
})
