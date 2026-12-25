// =====================================================================
// 图 13.34 —— 渠底高程突变 Δz 与宽度 w 的局部渠段
// 原图：figures/fig13.34.png（1157×990，仅底部示意，裁去 y<820）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1157
#let Y0 = 820
#let H = 170
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let Q(x, y) = P(x, y - Y0)

#let hatch(x0, x1, ytop, ybot, dx: 24) = {
  for x in range(x0, x1, step: dx) {
    draw.line(Q(x, ytop + 14), Q(x + 12, ytop), stroke: st(ink, 1.3pt))
    draw.line(Q(x, ytop), Q(x + 12, ytop + 14), stroke: st(ink, 1.2pt))
  }
  draw.line(Q(x0, ytop), Q(x1, ytop), stroke: st(ink, 1.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 底床轮廓：左平台—凸起—跌落—右平台
  draw.line(Q(200, 930), Q(380, 930), stroke: st(ink, 1.6pt))
  draw.catmull(Q(380, 930), Q(405, 900), Q(450, 890), Q(510, 900),
    Q(550, 930), Q(590, 915), Q(640, 905), Q(700, 912),
    stroke: st(ink, 1.6pt), close: false)
  draw.line(Q(700, 912), Q(1040, 905), stroke: st(ink, 1.6pt))

  // 填充
  hatch(200, 380, 945, 985)
  hatch(390, 700, 925, 985)
  hatch(700, 1040, 920, 985)

  // 流向箭头 w 与竖向宽度
  arr((240, 855), (320, 855), t: 1.4pt, scale: 0.65)
  txt(295, 890, [$w$], size: 14pt)
  draw.line(Q(322, 860), Q(322, 920), stroke: st(ink, 1.4pt))
  draw.line(Q(322, 860), Q(312, 870), stroke: st(ink, 1.4pt))
  draw.line(Q(322, 920), Q(312, 910), stroke: st(ink, 1.4pt))

  // Δz 标注
  txt(755, 858 - Y0, [$Δ z$], size: 14pt)
  draw.line(Q(810, 880), Q(810, 905), stroke: st(ink, 1.4pt))
  draw.line(Q(810, 880), Q(800, 890), stroke: st(ink, 1.4pt))
  draw.line(Q(810, 905), Q(800, 895), stroke: st(ink, 1.4pt))
})
