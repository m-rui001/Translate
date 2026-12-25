// =====================================================================
// 图 4.4 —— 算术电路（输入 1, x1, x2, x3, x4；中间 −、+、× 节点）
// 原图：figures/fig4.4.png（640×493）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 640
#let H = 493
#let k = kit(W, H, wcm: 9.0)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 9.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 15pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 1.4pt)
  let nodes = (
    (315, 70, 23, [$times$]),
    (238, 219, 23, [$times$]),
    (465, 145, 23, [$-$]),
    (160, 290, 23, [$-$]),
    (423, 234, 23, [$+$]),
    (498, 234, 23, [$times$]),
    (120, 385, 23, [$1$]),
    (197, 385, 23, [$x_1$]),
    (300, 385, 23, [$x_2$]),
    (399, 385, 23, [$x_3$]),
    (514, 385, 23, [$x_4$]),
  )
  for (x, y, r, lab) in nodes {
    circle(x, y, r, stroke: lw)
    txt(x, y, lab, size: 15pt)
  }
  let sc = 0.6
  // 底层 → 中间层
  arr((126, 362), (152, 312), t: 1.6pt, scale: sc)
  arr((192, 362), (166, 312), t: 1.6pt, scale: sc)
  arr((154, 267), (224, 240), t: 1.6pt, scale: sc)
  arr((286, 367), (243, 240), t: 1.6pt, scale: sc)
  // 右侧 + / × 节点：x3、x4 交叉接入
  arr((397, 362), (416, 259), t: 1.6pt, scale: sc)
  arr((510, 362), (429, 259), t: 1.6pt, scale: sc)
  arr((401, 360), (492, 260), t: 1.6pt, scale: sc)
  arr((516, 362), (505, 259), t: 1.6pt, scale: sc)
  // 中间层 → 上层
  arr((252, 198), (302, 91), t: 1.6pt, scale: sc)
  arr((418, 211), (455, 164), t: 1.6pt, scale: sc)
  arr((495, 211), (475, 164), t: 1.6pt, scale: sc)
  // 右上层 → 根
  arr((448, 128), (343, 86), t: 1.6pt, scale: sc)
})
