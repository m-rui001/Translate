// =====================================================================
// 图 4.7 —— 方块歧管（左）与抽壳后的方块设计（右）
// 原图：figures/fig4.7.jpg（778×342）
// 结构：左：半透明灰色立方体，内部可见完整的歧管；右：浅灰抽壳盒体
//       与圆筒形凸台（中央大圆筒、左右两个小圆筒），边缘有蓝色细线
//       （抽壳开口边）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 342
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let grey = rgb("#9a9a9a")
#let grey2 = rgb("#6a6a6a")
#let grey3 = rgb("#c0c0c0")
#let grey4 = rgb("#d8d8d8")
#let blue = rgb("#3a5ac8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：半透明立方体与内部歧管 =================
  // 后 / 上表面（浅灰半透明近似用浅色）
  // 立方体顶面
  let ctop = ((48, 66), (196, 18), (346, 60), (200, 108))
  let cfront = ((48, 66), (200, 108), (200, 300), (48, 258))
  let cside = ((200, 108), (346, 60), (346, 252), (200, 300))
  // 先画内部歧管（灰）
  // 立管
  draw.rect(P(168, 96), P(218, 268), fill: grey, stroke: 0.6pt + grey2)
  ell(193, 96, 25, 10, fill: grey3, stroke: 0.6pt + grey2)
  ell(193, 96, 17, 6, fill: rgb("#4a4a4a"), stroke: none)
  // 后方细立管
  draw.rect(P(270, 68), P(290, 244), fill: grey3, stroke: 0.6pt + grey2)
  ell(280, 68, 10, 5, fill: grey4, stroke: 0.5pt + grey2)
  // 斜向管
  pl(((206, 72), (232, 68), (256, 130), (250, 176), (232, 172), (234, 132)), close: true, fill: grey, stroke: 0.6pt + grey2)
  // 左侧弯管
  pl(((74, 142), (94, 118), (116, 128), (124, 154), (124, 266), (100, 266), (100, 160), (86, 148)), close: true, fill: grey, stroke: 0.6pt + grey2)
  // 左前水平支管
  draw.rect(P(84, 180), P(170, 212), fill: grey, stroke: 0.6pt + grey2)
  ell(104, 196, 22, 18, fill: grey3, stroke: 0.6pt + grey2)
  ell(104, 196, 15, 12, fill: rgb("#4a4a4a"), stroke: none)
  // 右侧水平支管三根
  for k in range(3) {
    let y = 110 + k * 36
    draw.rect(P(218, y), P(314, y + 22), fill: grey, stroke: 0.6pt + grey2)
    ell(314, y + 11, 8, 11, fill: grey2, stroke: 0.6pt + grey2)
    ell(314, y + 11, 4, 6, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 下部短管
  draw.rect(P(190, 236), P(232, 250), fill: grey, stroke: 0.5pt + grey2)

  // 再画半透明立方体（浅灰填充 + 虚线边）
  pl(ctop, close: true, fill: rgb("#e8e8e8").transparentize(55%), stroke: st(grey2, 1.0pt))
  pl(cfront, close: true, fill: rgb("#c8c8c8").transparentize(65%), stroke: st(grey2, 1.0pt))
  pl(cside, close: true, fill: rgb("#b8b8b8").transparentize(70%), stroke: st(grey2, 1.0pt))
  // 后棱虚线
  ln((48, 66), (48, 240), stroke: st(grey2, 0.8pt, dash: (3pt, 2pt)))
  ln((48, 240), (200, 282), stroke: st(grey2, 0.8pt, dash: (3pt, 2pt)))
  ln((48, 240), (194, 192), stroke: st(grey2, 0.8pt, dash: (3pt, 2pt)))
  // 蓝色边线（布尔操作后的高亮边）
  ln((200, 108), (332, 64), stroke: st(blue, 0.8pt))

  // ================= 右：抽壳盒体 =================
  // 顶面（浅灰大平行四边形，带开口）
  pl(((402, 128), (556, 86), (760, 138), (620, 182)), close: true, fill: rgb("#9a9aa8"), stroke: 0.7pt + grey2)
  // 内腔（更浅，向内缩进）
  pl(((430, 130), (556, 98), (730, 142), (612, 176)), close: true, fill: rgb("#b0b0bc"), stroke: st(blue, 1.2pt))
  // 正面（左前侧壁）
  pl(((402, 128), (620, 182), (620, 268), (402, 210)), close: true, fill: rgb("#70707c"), stroke: 0.7pt + grey2)
  // 右侧面
  pl(((620, 182), (760, 138), (760, 222), (620, 268)), close: true, fill: rgb("#5a5a66"), stroke: 0.7pt + grey2)
  // 开口边缘蓝色高亮
  ln((430, 130), (612, 176), stroke: st(blue, 1.4pt))
  ln((612, 176), (730, 142), stroke: st(blue, 1.4pt))
  // 中央大圆筒（凸台）
  draw.rect(P(516, 100), P(614, 172), fill: rgb("#8a8a96"), stroke: 0.7pt + grey2)
  ell(565, 100, 49, 22, fill: rgb("#9a9aa8"), stroke: 0.7pt + grey2)
  ell(565, 100, 35, 14, fill: rgb("#4a4a54"), stroke: 0.6pt + grey2)
  ell(565, 172, 49, 22, fill: rgb("#70707c"), stroke: 0.7pt + grey2)
  // 红色小标记（孔内）
  ln((556, 96), (574, 96), stroke: st(rgb("#d83a2a"), 1.2pt))
  ln((565, 88), (565, 104), stroke: st(rgb("#d83a2a"), 1.2pt))
  // 左侧小圆筒
  draw.rect(P(456, 120), P(494, 162), fill: rgb("#8a8a96"), stroke: 0.6pt + grey2)
  ell(475, 120, 19, 9, fill: rgb("#9a9aa8"), stroke: 0.6pt + grey2)
  ell(475, 120, 12, 5, fill: rgb("#4a4a54"), stroke: 0.5pt + grey2)
  ell(475, 162, 19, 9, fill: rgb("#70707c"), stroke: 0.6pt + grey2)
  // 右侧小圆筒
  draw.rect(P(644, 120), P(682, 162), fill: rgb("#8a8a96"), stroke: 0.6pt + grey2)
  ell(663, 120, 19, 9, fill: rgb("#9a9aa8"), stroke: 0.6pt + grey2)
  ell(663, 120, 12, 5, fill: rgb("#4a4a54"), stroke: 0.5pt + grey2)
  ell(663, 162, 19, 9, fill: rgb("#70707c"), stroke: 0.6pt + grey2)
  // 蓝色小箭头（旋转/移动示意）在顶面上
  ln((400, 150), (420, 140), stroke: st(blue, 1.0pt))
  ln((400, 150), (420, 140), stroke: st(blue, 1.0pt))
  // 左下小坐标轴
  draw.line(P(8, 316), P(34, 316), stroke: st(rgb("#c83a2a"), 1.4pt))
  draw.line(P(8, 316), P(8, 290), stroke: st(rgb("#3a9a3a"), 1.4pt))
  draw.line(P(8, 316), P(-8, 328), stroke: st(rgb("#3a5ac8"), 1.4pt))
})
