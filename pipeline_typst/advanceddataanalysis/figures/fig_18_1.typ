// 图 18.1：两因子（F1, F2）与四个观测变量（X1–X4）的图模型
#set page(width: 10cm, height: (10 * 228 / 534) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 534
#let H = 228
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let circ(x, y, r, body) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: 9pt, fill: ink, body), anchor: "center")
}
#let boxl(x, y, w, h, body) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: 9pt, fill: ink, body), anchor: "center")
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  circ(185, 28, 25, [$F_2$])
  circ(345, 28, 25, [$F_1$])
  boxl(57, 130, 40, 26, [$X_4$])
  boxl(196, 130, 40, 26, [$X_1$])
  boxl(345, 130, 40, 26, [$X_2$])
  boxl(496, 130, 40, 26, [$X_3$])
  // F2 → X4, X1, X2
  arr(165, 48, 68, 117)
  arr(185, 53, 193, 117)
  arr(205, 48, 335, 117)
  // F1 → X1, X2, X3
  arr(325, 48, 205, 117)
  arr(345, 53, 345, 117)
  arr(365, 48, 490, 117)
})
