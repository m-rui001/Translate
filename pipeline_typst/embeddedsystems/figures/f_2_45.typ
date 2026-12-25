// 图 2.45 列车单线轨道占用示意图（进入/离开与冲突）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 372 / 819, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(819, 372, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  let hi = (0, 3)   // 高亮：左上圆与中心圆

  // 顶部说明文字与虚线箭头
  txt(175, 36, [train entering track from the left], px: 18)
  txt(650, 36, [train leaving track to the right], px: 18)
  arr(268, 52, 268, 74, col: c, lw: 0.8, scale: 0.3, dash: (3pt, 2pt))
  arr(560, 52, 560, 74, col: c, lw: 0.8, scale: 0.3, dash: (3pt, 2pt))

  // 左侧竖直矩形
  rect(128, 132, 156, 208, fill: white, stroke: c, lw: 0.9)
  rect(690, 132, 718, 208, fill: white, stroke: c, lw: 0.9)
  // 中部方形
  rect(380, 78, 442, 118, fill: white, stroke: c, lw: 0.9)
  rect(360, 212, 422, 252, fill: white, stroke: c, lw: 0.9)
  // 圆形节点
  let circles = (
    (270, 86), (470, 58), (620, 86),
    (280, 236), (540, 236), (655, 236),
    (180, 168), (660, 168),
  )
  for i in range(circles.len()) {
    circ(circles.at(i).at(0), circles.at(i).at(1), 14, fill: white, stroke: c, lw: 0.9)
    if i in hi {
      circ(circles.at(i).at(0), circles.at(i).at(1), 3.5, fill: c, stroke: none)
    }
  }
  // 中心圆
  circ(445, 168, 13, fill: white, stroke: c, lw: 0.9)
  circ(445, 168, 5, fill: c, stroke: none)
  txt(445, 300, [track available], px: 18)
  // 交叉连线
  pl(((156, 160), (292, 142), (380, 100)), stroke: c, lw: 0.8)
  arr(376, 102, 382, 98, col: c, lw: 0.8, scale: 0.25)
  pl(((442, 100), (540, 190), (690, 160)), stroke: c, lw: 0.8)
  arr(686, 160, 692, 158, col: c, lw: 0.8, scale: 0.25)
  pl(((445, 181), (540, 200), (640, 230)), stroke: c, lw: 0.8)
  pl(((445, 155), (380, 220)), stroke: c, lw: 0.8)
  pl(((156, 200), (360, 230)), stroke: c, lw: 0.8)
  pl(((422, 232), (540, 232), (690, 200)), stroke: c, lw: 0.8)
  // 文字标注
  txt(142, 112, [train wanting to go right], px: 18)
  txt(470, 112, [train going to the right], px: 18)
  txt(520, 282, [train going to the left], px: 18)
  txt(420, 322, [single-laned], px: 18)
  // 底部左右方向箭头
  arr(372, 302, 320, 302, col: c, lw: 0.7, scale: 0.3)
  arr(520, 302, 572, 302, col: c, lw: 0.7, scale: 0.3)
})
