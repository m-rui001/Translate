// =====================================================================
// 图 contact_stribeck —— Stribeck 摩擦模型：静摩擦/动摩擦与相对速度
// 原图：figures/contact_stribeck.jpg（1161×396）
// 左：库仑型（静摩擦跳变、动摩擦平台）；右：平滑 Stribeck 曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1161
#let H = 396
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, pl, arr, txt) = (k.P, k.ln, k.pl, k.arr, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")
#let blue = rgb("#2e86c1")
#let green = rgb("#7fb241")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左图 ----------------
  arr((20, 230), (600, 230), t: 1.8pt, scale: 0.6)
  arr((210, 360), (210, 40), t: 1.8pt, scale: 0.6)
  txt(100, 45, [$f_t / f_n$], size: 14pt)
  txt(470, 290, [$t dot v$], size: 14pt)
  // 静摩擦/动摩擦平台与竖直跳变
  ln((210, 105), (210, 345), stroke: st(blue, 3.2pt))
  ln((210, 100), (390, 100), stroke: st(blue, 2.4pt))
  ln((210, 150), (520, 150), stroke: st(blue, 2.4pt))
  ln((20, 330), (210, 330), stroke: st(blue, 2.4pt))
  ln((195, 100), (225, 100), stroke: st(blue, 1.6pt))
  ln((195, 150), (225, 150), stroke: st(blue, 1.6pt))
  ln((195, 330), (225, 330), stroke: st(blue, 1.6pt))
  txt(230, 85, [$mu_("static")$], size: 13pt, fill: blue)
  txt(400, 140, [$mu_("dynamic")$], size: 13pt, fill: blue)

  // ---------------- 右图 ----------------
  arr((640, 230), (1130, 230), t: 1.8pt, scale: 0.6)
  arr((870, 360), (870, 40), t: 1.8pt, scale: 0.6)
  txt(930, 50, [$f_t / f_n$], size: 14pt)
  txt(1060, 290, [$t dot v$], size: 14pt)
  txt(680, 105, [$mu_("static")$], size: 12pt)
  txt(680, 145, [$mu_("dynamic")$], size: 12pt)
  // 蓝色曲线：过原点的平滑饱和曲线
  pl(((660, 320), (790, 308), (840, 270), (870, 230), (900, 175), (925, 130), (950, 105), (1050, 105)),
    stroke: st(blue, 2.6pt))
  // 绿色曲线：先过冲峰值后回落至动摩擦平台
  pl(((660, 335), (790, 320), (830, 300), (860, 250), (880, 200), (905, 140), (930, 115), (955, 130), (990, 140), (1050, 140)),
    stroke: st(green, 2.6pt))
})
