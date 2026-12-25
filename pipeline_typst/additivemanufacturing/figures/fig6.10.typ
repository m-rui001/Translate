// =====================================================================
// 图 6.10 —— 型芯/型腔背面的加高（示意图）
// 原图：figures/fig6.10.jpg（510×204）
// 结构：轴测视角的橙棕色大块镶件（背面上表面布满小盲孔/凸台，下方
//       伸出若干型芯）；左上标注“加 0.2 mm”并有两枚尺寸箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 204
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let topc = rgb("#d06a3a")
#let sidec = rgb("#b05a30")
#let frontc = rgb("#d08a4a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(60, 10, [加 0.2 mm], size: 11pt, fill: black, anchor: "west")

  // ---- 底部伸出的型芯（多根小柱）----
  for (i, x) in (140, 200, 250, 300, 348, 392).enumerate() {
    let h = 20 + (if i == 2 { 22 } else if i == 3 { 8 } else { 0 })
    draw.rect(P(x, 132), P(x + 26, 162 + h), fill: sidec, stroke: 0.5pt + rgb("#7a3a1a"))
    draw.rect(P(x + 4, 162 + h), P(x + 22, 172 + h), fill: frontc, stroke: 0.5pt + rgb("#7a3a1a"))
  }

  // ---- 主体：顶面（大平行四边形）----
  let top = ((8, 66), (378, 14), (498, 76), (128, 134))
  pl(top, close: true, fill: topc, stroke: 0.8pt + rgb("#8a3a1a"))
  // 前侧面
  pl(((8, 66), (128, 134), (128, 162), (8, 96)), close: true, fill: frontc, stroke: 0.8pt + rgb("#8a3a1a"))
  // 右侧面
  pl(((128, 134), (498, 76), (498, 108), (128, 162)), close: true, fill: sidec, stroke: 0.8pt + rgb("#8a3a1a"))

  // ---- 顶面小孔（椭圆）----
  for (x, y) in (
    (150, 82), (196, 76), (240, 68), (282, 62), (330, 56), (372, 50),
    (176, 96), (228, 88), (278, 82), (322, 74), (366, 68), (410, 62),
    (210, 108), (264, 100), (312, 92), (360, 84), (402, 78), (446, 72),
    (240, 118), (300, 110), (352, 102), (398, 94), (440, 88),
  ) {
    ell(x, y, 5, 3, fill: rgb("#8a3a1a"), stroke: none)
  }
  // 左侧两枚尺寸箭头（竖向）
  ln((10, 78), (10, 104), stroke: st(black, 1.0pt))
  pl(((4, 90), (16, 90), (10, 78)), close: true, fill: black, stroke: none)
  pl(((4, 90), (16, 90), (10, 104)), close: true, fill: black, stroke: none)
  ln((38, 86), (38, 114), stroke: st(black, 1.0pt))
  pl(((32, 100), (44, 100), (38, 86)), close: true, fill: black, stroke: none)
  pl(((32, 100), (44, 100), (38, 114)), close: true, fill: black, stroke: none)
})
