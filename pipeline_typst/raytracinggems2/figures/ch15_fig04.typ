// ============================================================
// 图 15-4：三个实例（同一兔子 BLAS 复用两次）与 6 条命中组记录
// 坐标沿用原图 849×484 像素。
// ============================================================
#set page(width: 849pt, height: 484pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 484), fill: white, stroke: none)
  blas-top()

  draw.content(P(15, 184), anchor: "west", text(size: 16pt, weight: "bold")[含三个实例的场景：])
  // 实例 0（右上）与实例 -1（左下）：同一绿色兔子
  draw.rect(P(118, 196), P(188, 262), stroke: 1.6pt + black, fill: none)
  bunny(152, 230, 0.62, rgb(155, 190, 20))
  draw.rect(P(188, 218), P(250, 274), stroke: 1.6pt + black, fill: none)
  bunny(218, 246, 0.54, rgb(155, 190, 20))
  draw.content(P(110, 286), anchor: "west", text(size: 12pt)[$I^0_("offset") = 0$])
  draw.content(P(186, 300), anchor: "west", text(size: 12pt)[$I^(-1)_("offset") = 0$])
  // 实例 1：紫色茶壶 + 淡紫兔子
  draw.rect(P(256, 198), P(398, 302), stroke: 1.6pt + black, fill: none)
  teapot(318, 266, 0.54, rgb(178, 160, 196))
  bunny(360, 212, 0.64, rgb(170, 175, 205))
  draw.content(P(324, 318), anchor: "center", text(size: 12pt)[$I^1_("offset") = 2$])

  let g = rgb(155, 190, 20)
  let p = rgb(170, 150, 196)
  hg-detailed(412, 232, (
    (g, "主光线", 0), (g, "阴影", 1), (g, "主光线", 0),
    (p, "阴影", 1), (p, "主光线", 0), (p, "阴影", 1),
  ), cw: 58)

  draw.line(P(14, 466), P(836, 466), stroke: 4pt + rgb(0, 71, 49))
})
