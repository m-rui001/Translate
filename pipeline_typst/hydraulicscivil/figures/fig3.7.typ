// =====================================================================
// 图 3.7 —— 两平行平板间的剪切流动（速度剖面 dv、间距 dn、外力 F）
// 原图：figures/fig3.7.png（483×246）
// 上板受力 F 右移，速度沿板间距线性分布；箭头表示流速大小。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 483
#let H = 246
#let k = kit(W, H, wcm: 9.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上下平板（粗线）
  draw.line(P(172, 57), P(352, 57), stroke: st(ink, 2.6pt))
  draw.line(P(83, 215), P(446, 215), stroke: st(ink, 2.6pt))

  // 竖直基准线
  draw.line(P(214, 57), P(214, 215), stroke: st(ink, 1.8pt))
  // 线性速度剖面斜线（上端偏移、下端在基准线上）
  draw.line(P(304, 57), P(214, 215), stroke: st(ink, 1.8pt))

  // 速度箭头（自上而下长度递减）
  let arrows = ((76, 268), (122, 258), (169, 249))
  for (y, xt) in arrows {
    draw.line(P(214, y), P(xt, y), stroke: st(ink, 1.8pt),
      mark: (end: "triangle", scale: 1.15, fill: ink))
  }

  // 上方外力 F
  draw.line(P(385, 57), P(464, 57), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.5, fill: ink))
  txt(418, 98, [F], size: 19pt)

  // 左侧间距标注 dn
  draw.line(P(83, 72), P(83, 200), stroke: st(ink, 1.8pt))
  draw.line(P(72, 78), P(94, 68), stroke: st(ink, 2.0pt))
  draw.line(P(72, 206), P(94, 196), stroke: st(ink, 2.0pt))
  txt(48, 132, [DN], size: 20pt)

  // 速度差标注 dv
  txt(302, 140, [DV], size: 20pt)
})
