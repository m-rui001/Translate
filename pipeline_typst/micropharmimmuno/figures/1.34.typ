// =====================================================================
// 图 1.34 —— T 细胞受体（TCR）α/β 异二聚体的结构域与跨膜拓扑示意
// 原图：1.34.jpg（502×426）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 502
#let H = 426
#let k = kit(W, H, wcm: 10.5)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 10.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let green = rgb("#6aa84a")
#let green-d = rgb("#3e6a28")
#let purple = rgb("#8a5aa8")
#let purple-d = rgb("#5a3a70")
#let yellow = rgb("#f0d88a")
#let yellow-d = rgb("#c0a850")
#let pink = rgb("#f0a0a0")
#let pink-d = rgb("#a04a4a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 细胞膜（黄色横向带，位于两侧链后方）----
  rect(178, 302, 502, 390, fill: yellow, stroke: st(yellow-d, 1.4pt))
  txt(402, 336, [T 细胞质膜], size: 8.6pt)
  txt(402, 358, [膜], size: 8.6pt)

  // ---- 两条跨膜多肽链：α（左）与 β（右）----
  // α 链
  rect(232, 70, 256, 190, fill: green, stroke: st(green-d, 1.4pt))
  rect(232, 190, 256, 426, fill: purple, stroke: st(purple-d, 1.4pt))
  txt(244, 232, [α], size: 9pt, fill: white)
  // β 链
  rect(300, 70, 324, 190, fill: green, stroke: st(green-d, 1.4pt))
  rect(300, 190, 324, 426, fill: purple, stroke: st(purple-d, 1.4pt))
  txt(312, 232, [β], size: 9pt, fill: white)

  // ---- 链间二硫键（粉红横桥）----
  rect(256, 268, 300, 282, fill: pink, stroke: st(pink-d, 1.3pt))
  txt(408, 218, [二硫键], size: 8.6pt)
  draw.line(P(400, 228), P(284, 274), stroke: st(ink, 1.2pt))

  // ---- 顶部：抗原结合位点括号 ----
  txt(300, 12, [抗原结合位点], size: 8.8pt)
  draw.line(P(300, 26), P(300, 42), stroke: st(ink, 1.4pt))
  draw.line(P(268, 42), P(300, 42), P(332, 42), stroke: st(ink, 1.4pt))
  draw.line(P(268, 42), P(268, 62), stroke: st(ink, 1.4pt))
  draw.line(P(332, 42), P(332, 62), stroke: st(ink, 1.4pt))

  // ---- 左侧括号与区域标注 ----
  // variable region
  draw.line(P(150, 70), P(166, 70), P(166, 190), P(150, 190), stroke: st(ink, 1.3pt))
  draw.line(P(150, 130), P(96, 130), stroke: st(ink, 1.3pt))
  txt(8, 152, [可变], size: 8.6pt)
  txt(8, 172, [区], size: 8.6pt)
  // constant region
  draw.line(P(150, 196), P(166, 196), P(166, 310), P(150, 310), stroke: st(ink, 1.3pt))
  draw.line(P(150, 250), P(96, 250), stroke: st(ink, 1.3pt))
  txt(8, 272, [恒定], size: 8.6pt)
  txt(8, 292, [区], size: 8.6pt)
  // transmembrane region
  draw.line(P(178, 310), P(190, 310), P(190, 384), P(178, 384), stroke: st(ink, 1.3pt))
  draw.line(P(178, 348), P(160, 348), stroke: st(ink, 1.3pt))
  txt(0, 340, [跨膜], size: 8.2pt, anchor: "east")
  txt(0, 360, [区], size: 8.2pt, anchor: "east")
  // intracellular domain
  draw.line(P(150, 390), P(166, 390), P(166, 426), stroke: st(ink, 1.3pt))
  draw.line(P(150, 408), P(96, 408), stroke: st(ink, 1.3pt))
  txt(8, 400, [胞内], size: 8.4pt)
  txt(8, 420, [结构域], size: 8.4pt)
})
