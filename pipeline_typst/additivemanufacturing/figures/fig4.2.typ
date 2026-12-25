// =====================================================================
// 图 4.2 —— 对方块设计执行抽壳操作后的歧管设计
// 原图：figures/fig4.2.jpg（677×251）
// 结构：左：蓝色方块（顶面中央圆孔、侧面若干小孔）；中间：灰色向右
//       箭头 + 壳层 图标；右：灰色抽壳后的歧管（中间立管 + 多根
//       水平/斜向支管，管口为中空圆环）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 251
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#2a6ac0")
#let blue2 = rgb("#1a4a90")
#let blue3 = rgb("#4a8ad8")
#let grey = rgb("#8a8a8a")
#let grey2 = rgb("#5a5a5a")
#let grey3 = rgb("#b8b8b8")
#let grey4 = rgb("#d0d0d0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：蓝色方块（轴测）=================
  // 顶面
  pl(((76, 36), (186, 8), (304, 44), (196, 78)), close: true, fill: blue3, stroke: 0.7pt + blue2)
  // 正面（左）
  pl(((76, 36), (196, 78), (196, 210), (76, 168)), close: true, fill: blue, stroke: 0.7pt + blue2)
  // 右侧面
  pl(((196, 78), (304, 44), (304, 176), (196, 210)), close: true, fill: blue2, stroke: 0.7pt + blue2)
  // 顶面中央大圆孔
  ell(198, 40, 26, 12, fill: rgb("#7a7a7a"), stroke: 0.6pt + rgb("#444444"))
  // 顶面小孔
  ell(124, 34, 7, 4, fill: rgb("#7a7a7a"), stroke: none)
  ell(272, 44, 7, 4, fill: rgb("#7a7a7a"), stroke: none)
  // 正面小孔
  ell(126, 110, 7, 11, fill: rgb("#7a7a7a"), stroke: 0.5pt + rgb("#444444"))
  ell(160, 160, 6, 8, fill: rgb("#7a7a7a"), stroke: 0.5pt + rgb("#444444"))
  ell(120, 160, 6, 8, fill: rgb("#7a7a7a"), stroke: 0.5pt + rgb("#444444"))
  // 右侧面小孔
  ell(262, 110, 6, 9, fill: rgb("#7a7a7a"), stroke: 0.5pt + rgb("#444444"))
  ell(274, 150, 5, 7, fill: rgb("#7a7a7a"), stroke: 0.5pt + rgb("#444444"))

  // ================= 中：箭头 + 壳层 图标 =================
  // 灰色向右箭头
  pl(((238, 146), (288, 146), (288, 132), (308, 152), (288, 172), (288, 158), (238, 158)), close: true, fill: grey3, stroke: 0.8pt + grey2)
  // 壳层 小立方体图标（白底蓝面）
  draw.rect(P(300, 134), P(324, 150), fill: white, stroke: 0.8pt + rgb("#222222"))
  pl(((300, 134), (308, 128), (330, 128), (324, 134)), close: true, fill: rgb("#e8e8e8"), stroke: 0.7pt + rgb("#222222"))
  pl(((324, 134), (330, 128), (330, 144), (324, 150)), close: true, fill: blue, stroke: 0.7pt + rgb("#222222"))
  draw.rect(P(304, 138), P(320, 146), fill: blue3, stroke: 0.5pt + rgb("#222222"))
  txt(314, 170, [壳层], size: 12pt, fill: black)
  // 第二个箭头
  pl(((336, 146), (386, 146), (386, 132), (406, 152), (386, 172), (386, 158), (336, 158)), close: true, fill: grey3, stroke: 0.8pt + grey2)

  // ================= 右：灰色歧管 =================
  // 后方立管（细长）
  draw.rect(P(588, 34), P(618, 212), fill: grey3, stroke: 0.7pt + grey2)
  ell(603, 34, 15, 7, fill: grey4, stroke: 0.6pt + grey2)
  ell(603, 34, 8, 4, fill: grey, stroke: none)
  // 斜向大管（右上到左下，在主立管后方）
  draw.rect(P(536, 56), P(566, 212), fill: grey, stroke: 0.7pt + grey2)
  pl(((536, 56), (550, 44), (580, 48), (566, 60)), close: true, fill: grey4, stroke: 0.6pt + grey2)
  // 中央主立管（粗）
  draw.rect(P(466, 30), P(536, 220), fill: grey, stroke: 0.7pt + grey2)
  ell(501, 30, 35, 14, fill: grey3, stroke: 0.7pt + grey2)
  ell(501, 30, 24, 9, fill: rgb("#4a4a4a"), stroke: 0.5pt + grey2)
  ell(501, 220, 35, 12, fill: grey2, stroke: 0.7pt + grey2)
  // 左上弯管（从主管向左上弯出）
  pl(((450, 62), (468, 48), (484, 58), (484, 80), (460, 110), (436, 114), (436, 96), (450, 88)), close: true, fill: grey, stroke: 0.7pt + grey2)
  ell(443, 100, 14, 9, fill: grey3, stroke: 0.7pt + grey2)
  ell(443, 100, 7, 4, fill: rgb("#4a4a4a"), stroke: none)
  // 右侧水平支管（三根，开口朝右）
  for k in range(3) {
    let y = 96 + k * 30
    draw.rect(P(536, y), P(612, y + 22), fill: grey, stroke: 0.7pt + grey2)
    ell(612, y + 11, 8, 11, fill: grey2, stroke: 0.7pt + grey2)
    ell(612, y + 11, 4, 6, fill: rgb("#4a4a4a"), stroke: none)
    // 根部法兰
    ell(536, y + 11, 5, 12, fill: grey3, stroke: 0.5pt + grey2)
  }
  // 左前水平支管（一根，开口朝左下）
  draw.rect(P(420, 166), P(470, 190), fill: grey, stroke: 0.7pt + grey2)
  ell(420, 178, 8, 12, fill: grey2, stroke: 0.7pt + grey2)
  ell(420, 178, 4, 6, fill: rgb("#4a4a4a"), stroke: none)
  // 左后支管
  draw.rect(P(400, 160), P(436, 180), fill: grey3, stroke: 0.7pt + grey2)
  ell(400, 170, 7, 10, fill: grey, stroke: 0.6pt + grey2)
  // 底部支管（右下）
  draw.rect(P(520, 186), P(556, 200), fill: grey, stroke: 0.6pt + grey2)
  ell(520, 193, 6, 8, fill: grey2, stroke: 0.5pt + grey2)
})
