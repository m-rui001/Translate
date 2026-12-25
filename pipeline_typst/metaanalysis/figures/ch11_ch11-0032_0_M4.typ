// ============================================================
// 图 11.4 结构方程模型路径图 M4 示例：残差方差矩阵 S
// 原图：ch11_ch11-0032_0_M4.png（592×314，透明底）
// S = diag(σ²_x, σ²_ey)。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 592
#let H = 314
#let k = kit(W, H, wcm: 6.8, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 6.8cm, height: 6.8cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(65, 112, [$S =$], size: 17pt)
  txt(285, 34, [$x$], size: 14pt)
  txt(412, 34, [$y$], size: 14pt)
  txt(238, 112, [$x$], size: 14pt)
  txt(238, 228, [$y$], size: 14pt)
  // 方括号
  ln((305, 80), (295, 80), stroke: st(ink, 1.3pt))
  ln((295, 80), (295, 290), stroke: st(ink, 1.3pt))
  ln((295, 290), (305, 290), stroke: st(ink, 1.3pt))
  ln((565, 80), (575, 80), stroke: st(ink, 1.3pt))
  ln((575, 80), (575, 290), stroke: st(ink, 1.3pt))
  ln((575, 290), (565, 290), stroke: st(ink, 1.3pt))
  // 元素
  txt(352, 108, [$sigma_x^2$], size: 15pt)
  txt(472, 112, [$0$], size: 15pt)
  txt(352, 232, [$0$], size: 15pt)
  txt(476, 228, [$sigma_(e y)^2$], size: 15pt)
})
