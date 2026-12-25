// =====================================================================
// 图 5.1 —— 流体微元 dx·dz 在 dt 内的剪切/平移变形
// 原图：figures/fig5.1.png（629×587）
// 实线矩形为初始微元，虚线为变形后位置（dx + ∂u/∂x·dx·dt）；
// 左右两侧速度分别为 u + ∂u/∂x·(-dx/2) 与 u + ∂u/∂x·(dx/2)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 629
#let H = 587
#let k = kit(W, H, wcm: 12.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dashl = (8pt, 5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 初始微元（实线矩形）
  draw.rect(P(110, 111), P(478, 424), stroke: st(ink, 2.0pt))
  // 变形后右边界（虚线矩形延伸）
  draw.line(P(478, 111), P(587, 111), P(587, 424), P(478, 424),
    stroke: st(ink, 1.8pt, dash: dashl))
  // 左侧位移后的竖直虚线
  draw.line(P(167, 111), P(167, 424), stroke: st(ink, 1.8pt, dash: dashl))

  // 实线对角线（初始微元）
  draw.line(P(110, 111), P(478, 424), stroke: st(ink, 1.2pt))
  draw.line(P(110, 424), P(478, 111), stroke: st(ink, 1.2pt))
  // 虚线对角线（变形后）
  draw.line(P(167, 111), P(587, 424), stroke: st(ink, 1.3pt, dash: dashl))
  draw.line(P(167, 424), P(587, 111), stroke: st(ink, 1.3pt, dash: dashl))

  // 中心质点与速度 u 箭头
  draw.circle(P(294, 267), radius: 11 * u, stroke: st(ink, 1.8pt))
  draw.circle(P(294, 267), radius: 4.5 * u, fill: ink)
  arr((294, 267), (386, 267), t: 2.6pt, scale: 1.35)
  txt(328, 292, [u], size: 15pt, style: "italic")

  // 左、右边界速度箭头
  arr((110, 258), (165, 258), t: 2.4pt, scale: 1.25)
  arr((478, 245), (582, 245), t: 2.4pt, scale: 1.25)

  // 尺寸标注 dx（下方实线）
  draw.line(P(100, 448), P(486, 448), stroke: st(ink, 1.8pt))
  draw.line(P(94, 456), P(108, 440), stroke: st(ink, 2.0pt))
  draw.line(P(480, 456), P(494, 440), stroke: st(ink, 2.0pt))
  txt(282, 468, [dx], size: 15pt)

  // 变形后长度标注（下方虚线）
  draw.line(P(165, 505), P(586, 505), stroke: st(ink, 1.8pt, dash: dashl))
  draw.line(P(160, 513), P(174, 497), stroke: st(ink, 2.0pt))
  draw.line(P(578, 513), P(592, 497), stroke: st(ink, 2.0pt))

  // 左侧 dz 尺寸
  draw.line(P(80, 100), P(80, 435), stroke: st(ink, 1.8pt))
  draw.line(P(72, 110), P(88, 92), stroke: st(ink, 2.0pt))
  draw.line(P(72, 443), P(88, 425), stroke: st(ink, 2.0pt))
  txt(52, 276, [dz], size: 15pt)

  // 顶部速度公式
  let ml(x, y, body) = txt(x, y, body, size: 15pt)
  ml(180, 58, [$u + frac(partial u, partial x) ( -frac(d x, 2) )$])
  ml(534, 46, [$u + frac(partial u, partial x) frac(d x, 2)$])
  // 底部变形后长度公式
  ml(378, 556, [$d x + frac(partial u, partial x) d x d t$])
})
