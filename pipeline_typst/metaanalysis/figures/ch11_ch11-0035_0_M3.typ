// ============================================================
// 图 11.5 结构方程模型路径图 M3 示例：滤波/选择矩阵 F
// 原图：ch11_ch11-0035_0_M3.png（511×299，透明底）
// F = 单位矩阵 [[1, 0], [0, 1]]。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 511
#let H = 299
#let k = kit(W, H, wcm: 6.2, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 6.2cm, height: 6.2cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(62, 112, [$F =$], size: 17pt)
  txt(250, 34, [$x$], size: 14pt)
  txt(366, 34, [$y$], size: 14pt)
  txt(214, 112, [$x$], size: 14pt)
  txt(214, 228, [$y$], size: 14pt)
  // 方括号
  ln((275, 76), (265, 76), stroke: st(ink, 1.3pt))
  ln((265, 76), (265, 278), stroke: st(ink, 1.3pt))
  ln((265, 278), (275, 278), stroke: st(ink, 1.3pt))
  ln((488, 76), (498, 76), stroke: st(ink, 1.3pt))
  ln((498, 76), (498, 278), stroke: st(ink, 1.3pt))
  ln((498, 278), (488, 278), stroke: st(ink, 1.3pt))
  // 元素
  txt(312, 110, [$1$], size: 15pt)
  txt(412, 110, [$0$], size: 15pt)
  txt(312, 222, [$0$], size: 15pt)
  txt(412, 222, [$1$], size: 15pt)
})
