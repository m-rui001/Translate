// ============================================================
// 图 11.3 结构方程模型路径图 M2 示例：路径系数矩阵 A
// 原图：ch11_ch11-0029_0_M2.png（547×305，透明底）
// A = [[0, 0], [β1, 0]]（行 x,y；列 x,y）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 547
#let H = 305
#let k = kit(W, H, wcm: 6.5, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 6.5cm, height: 6.5cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(65, 118, [$A =$], size: 17pt)
  txt(280, 34, [$x$], size: 14pt)
  txt(422, 34, [$y$], size: 14pt)
  txt(235, 112, [$x$], size: 14pt)
  txt(235, 222, [$y$], size: 14pt)
  // 方括号
  ln((300, 78), (290, 78), stroke: st(ink, 1.3pt))
  ln((290, 78), (290, 282), stroke: st(ink, 1.3pt))
  ln((290, 282), (300, 282), stroke: st(ink, 1.3pt))
  ln((520, 78), (530, 78), stroke: st(ink, 1.3pt))
  ln((530, 78), (530, 282), stroke: st(ink, 1.3pt))
  ln((530, 282), (520, 282), stroke: st(ink, 1.3pt))
  // 元素
  txt(352, 112, [$0$], size: 15pt)
  txt(452, 112, [$0$], size: 15pt)
  txt(352, 222, [$beta_1$], size: 15pt)
  txt(452, 222, [$0$], size: 15pt)
})
