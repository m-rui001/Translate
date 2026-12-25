// ============================================================
// 图 15-5：两个实例、仅 3 条 Primary 命中组记录
// （去除阴影命中组，R_effect 均为 0）。坐标沿用原图 849×484 像素。
// ============================================================
#set page(width: 849pt, height: 484pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 484), fill: white, stroke: none)
  blas-top()

  draw.content(P(15, 184), anchor: "west", text(size: 16pt, weight: "bold")[含两个实例的场景：])
  draw.rect(P(140, 196), P(218, 262), stroke: 1.6pt + black, fill: none)
  bunny(178, 230, 0.62, rgb(155, 190, 20))
  draw.content(P(132, 286), anchor: "west", text(size: 12pt)[$I^0_("offset") = 0$])
  draw.rect(P(228, 188), P(392, 300), stroke: 1.6pt + black, fill: none)
  teapot(302, 266, 0.56, rgb(178, 160, 196))
  bunny(334, 206, 0.68, rgb(170, 175, 205))
  draw.content(P(336, 314), anchor: "center", text(size: 12pt)[$I^1_("offset") = 1$])

  let g = rgb(155, 190, 20)
  let p = rgb(170, 150, 196)
  hg-detailed(405, 232, (
    (g, "主光线", 0), (g, "主光线", 0), (p, "主光线", 0),
  ), cw: 58)

  draw.line(P(14, 466), P(836, 466), stroke: 4pt + rgb(0, 71, 49))
})
