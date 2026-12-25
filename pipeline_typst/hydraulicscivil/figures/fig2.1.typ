// =====================================================================
// 图 2.1 —— 流体质点的三维速度分量坐标系
// 原图：figures/fig2.1.png（564×342，顶部残留正文已裁去 30px）
// 坐标按原图像素量取（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 564
#let Y0 = 30
#let H = 312
#let k = kit(W, H + Y0, wcm: 11.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)
// 裁剪后的像素坐标（y 减去 Y0）
#let Q(x, y) = P(x, y - Y0)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 15pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(Q(0, Y0), Q(W, H + Y0), fill: white, stroke: none)

  // 三个坐标轴：z/w 向上、y/v 斜向右上、x/u 向右
  let o = (128, 292)
  draw.line(Q(o.at(0), o.at(1)), Q(128, 112), stroke: st(ink, 1.4pt),
    mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.line(Q(o.at(0), o.at(1)), Q(300, 108), stroke: st(ink, 1.4pt),
    mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.line(Q(o.at(0), o.at(1)), Q(380, 292), stroke: st(ink, 1.4pt),
    mark: (end: "stealth", scale: 0.9, fill: ink))

  // 轴标签
  txt(84, 102 - Y0, [z,w], size: 15pt)
  txt(336, 100 - Y0, [y,v], size: 15pt)
  txt(428, 286 - Y0, [x,u], size: 15pt)
})
