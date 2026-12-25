// =====================================================================
// 图 10.5 —— 样本大小、功效、显著性水平与效应量的关系（维恩式示意）
// 原图：figures/10.5.png（739×558）
// 四个相互重叠的彩色椭圆：上/下为淡紫（样本大小、效应量），
// 左/右为淡绿（功效、显著性水平），黄色描边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 739
#let H = 558
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, ellipse, rect, txt, bg, st) = (K.P, K.L, K.ellipse, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let lav = rgb(214, 214, 250)
  let grn = rgb(214, 250, 214)
  let yel = rgb("#f0fa00")

  ellipse(366, 140, 190, 130, fill: lav.transparentize(15%), c: yel, w: 3.0)
  ellipse(158, 270, 150, 140, fill: grn.transparentize(15%), c: yel, w: 3.0)
  ellipse(572, 270, 150, 140, fill: grn.transparentize(15%), c: yel, w: 3.0)
  ellipse(366, 407, 128, 128, fill: lav.transparentize(15%), c: yel, w: 3.0)

  // 白底标签遮住椭圆交线（与原图一致）
  rect(130, 222, 236, 268, fill: white, c: white, w: 0.1)
  rect(96, 282, 288, 328, fill: white, c: white, w: 0.1)
  rect(464, 218, 676, 264, fill: white, c: white, w: 0.1)
  rect(466, 282, 650, 328, fill: white, c: white, w: 0.1)
  rect(300, 388, 432, 434, fill: white, c: white, w: 0.1)
  rect(316, 452, 416, 490, fill: white, c: white, w: 0.1)

  txt(366, 96, [样本大小], px: 28)
  txt(366, 180, [N], px: 28)
  txt(183, 246, [功效], px: 28)
  txt(183, 305, [1 − P(II类错误)], px: 28)
  txt(570, 242, [显著性水平], px: 28)
  txt(558, 305, [P(I类错误)], px: 28)
  txt(366, 410, [效应量], px: 28)
  txt(366, 470, [效应量], px: 16)
})
