// =====================================================================
// 图 13.1 —— 五种调用图提取工具的 5 集合韦恩图
// 原图：figures/13.1.png（749×552）
// 红：调用图；青：Code2flow；紫：Pyan；绿：Understand；底部椭圆为第五集合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 749
#let H = 552
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, ellipse, txt, bg, st) = (K.P, K.L, K.line, K.ellipse, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e03030")
  let cyanc = rgb("#20d0d8")
  let purc = rgb("#8020b0")
  let grnc = rgb("#80d820")
  let orgc = rgb("#e07020")
  // 五个旋转椭圆
  ellipse(260, 300, 200, 108, fill: redc.transparentize(55%), c: redc, w: 4.0)
  ellipse(285, 190, 190, 92, fill: cyanc.transparentize(55%), c: cyanc, w: 4.0)
  ellipse(420, 180, 190, 92, fill: purc.transparentize(55%), c: purc, w: 4.0)
  ellipse(460, 290, 190, 100, fill: grnc.transparentize(55%), c: grnc, w: 4.0)
  ellipse(350, 370, 150, 90, fill: orgc.transparentize(50%), c: orgc, w: 4.0)
  // 集合名
  txt(50, 100, [调用图], px: 36, c: redc)
  txt(155, 46, [Code2flow], px: 32, c: cyanc)
  txt(385, 42, [Pyan], px: 32, c: purc)
  txt(520, 55, [Understand], px: 32, c: grnc)
  // 各区域数字
  let labs = ((145, 222, [30359]), (252, 118, [727]), (432, 96, [16076]), (585, 190, [367]), (250, 168, [254]), (360, 148, [879]), (440, 165, [2184]), (280, 235, [1193]), (405, 222, [4065]), (355, 278, [7791]), (245, 300, [2248]), (310, 310, [1287]), (385, 325, [50]), (480, 285, [52]), (350, 392, [125]))
  for (x, y, s) in labs { txt(x, y, s, px: 27) }
})
