// =====================================================================
// 图 11.45 —— 两个解释变量对 Y 的共享与非共享贡献（三圆维恩图）
// 原图：figures/11.45.png（759×1998，裁去上方留白，保留维恩图）
// 上粉圆 Y，左下蓝圆 X₁，右下绿圆 X₂；区域内数字为各部分的贡献量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 759
#let H = 720
#let oy = 1270
#let wcm = 8.9
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, circle, txt, bg) = (K.P, K.L, K.circle, K.txt, K.bg)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(38), lang: "zh", region: "cn")

#context canvas({
  bg()
  let pink = rgb("#f4a6b8")
  let bluc = rgb("#7fb6e0")
  let grnc = rgb("#8fd09a")
  let yel = rgb("#f5e642")
  let red = rgb("#e00000")
  let blu = rgb("#1a1ae0")
  let grn = rgb("#00d000")

  circle(282, 258, 155, fill: pink.transparentize(20%), c: pink.transparentize(20%), w: 0.5)
  circle(222, 430, 185, fill: bluc.transparentize(25%), c: bluc.transparentize(25%), w: 0.5)
  circle(392, 440, 175, fill: grnc.transparentize(25%), c: grnc.transparentize(25%), w: 0.5)

  // 变量名
  txt(282, 34, [Y], px: 62, c: black)
  txt(78, 646, [X₁], px: 62, c: black)
  txt(470, 646, [X₂], px: 62, c: black)

  // 区域数字
  txt(282, 246, [55], px: 44, c: yel)
  txt(188, 360, [10], px: 44, c: red)
  txt(392, 370, [20], px: 44, c: red)
  txt(290, 404, [15], px: 44, c: blu)
  txt(140, 500, [45], px: 44, c: yel)
  txt(300, 566, [5], px: 44, c: grn)
  txt(458, 516, [50], px: 44, c: yel)
})
