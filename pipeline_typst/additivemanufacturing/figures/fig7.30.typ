// =====================================================================
// 图 7.30 —— AM 实施策略概览（设计自由度递增的弯箭头）
// 原图：figures/fig7.30.jpg（677×430）
// 结构：一支向上弯曲的浅蓝大箭头，箭身上三个白色节点，分别对应
//       “已知几何/小修改”“面向非关键件的全新设计”“面向关键件的全新设计”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 430
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let 箭头fill = rgb("#d6dff0")
#let nodefill = rgb("#f4f4f4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 弯箭头：从左下角尖尾起，沿弧线上升，右上为箭头
  let pts_top = ((8, 415), (70, 320), (160, 235), (270, 165), (400, 105), (510, 50), (558, 18))
  let pts_bot = ((18, 425), (100, 360), (200, 300), (330, 250), (470, 205), (600, 165))
  // 用多边形近似弯箭身：上边 + 箭头头部 + 下边
  let body = (
    (8, 415), (70, 320), (160, 235), (270, 165), (400, 105), (510, 50), (558, 18),
    (640, 84), (585, 92), (530, 125), (470, 205), (330, 250), (200, 300), (100, 360), (18, 425),
  )
  pl(body, close: true, fill: 箭头fill, stroke: 1.0pt + rgb("#8a9ab8"))

  // 三个白色节点
  let nodes = (
    (70, 318, [已知几何或小幅修改，用于非关键零件]),
    (250, 222, [面向增材制造的新设计几何，用于非关键零件]),
    (430, 130, [面向增材制造的新设计几何，用于关键零件]),
  )
  for (nx, ny, label) in nodes {
    circle(nx, ny, 15, fill: nodefill, stroke: 0.9pt + rgb("#8a9ab8"))
    draw.content(P(nx + 26, ny + 44), anchor: "west", text(size: 7pt, fill: black, label))
  }
})
