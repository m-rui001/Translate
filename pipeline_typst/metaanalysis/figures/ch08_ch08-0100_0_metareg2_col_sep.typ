// ============================================================
// 图 8.6 连续预测变量的元回归关系示意图（双协变量模型）
// 原图：ch08_ch08-0100_0_metareg2_col_sep.png（1060×627）
// 三条平行/近似平行的直线对应 x₂ = 0、1、2 时 θ̂ 随 x₁ 的变化。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 627
#let k = kit(W, H, wcm: 10.5, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  arr((190, 577), (190, 45), t: 1.6pt, scale: 0.55)
  arr((190, 577), (872, 577), t: 1.6pt, scale: 0.55)
  txt(190, 36, [$hat(theta)$], size: 15pt)
  txt(892, 580, [$x_1$], size: 15pt)
  txt(180, 598, [0], size: 13pt)

  // ---- 三条回归线 ----
  ln((190, 332), (748, 98), stroke: st(rgb("#1f4e9c"), 1.8pt))
  txt(758, 98, [$x_2 = 2$], size: 14pt, fill: rgb("#1f4e9c"), anchor: "west")
  ln((190, 390), (748, 295), stroke: st(rgb("#707070"), 1.8pt))
  txt(758, 295, [$x_2 = 1$], size: 14pt, fill: rgb("#707070"), anchor: "west")
  ln((190, 442), (748, 455), stroke: st(rgb("#1f5c1f"), 1.8pt))
  txt(758, 455, [$x_2 = 0$], size: 14pt, fill: rgb("#1f5c1f"), anchor: "west")
})
