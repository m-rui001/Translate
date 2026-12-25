// 图 2.55 完整接收机模型（面板、轨道网络与状态机的总图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 387 / 542, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(542, 387, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  // 顶部小面板（缩略）
  circ(300, 48, 36, fill: white, lw: 0.9)
  for (cx, cy) in ((284, 36), (316, 36), (300, 62)) {
    circ(cx, cy, 9, fill: white, stroke: red, lw: 0.6)
    circ(cx, cy, 5, fill: yellow, stroke: none)
  }
  // 网络缩略图
  let rows = ((160, $t_3$), (196, $t_2$), (232, $t_1$), (268, $f_3$), (304, $f_2$), (340, $f_1$))
  for r in rows {
    circ(260, r.at(0), 9, fill: white, stroke: c, lw: 0.7)
    txt(274, r.at(0) - 2, r.at(1), px: 13)
    ln(20, r.at(0), 250, r.at(0), stroke: c, lw: 0.6)
  }
  rect(12, 150, 34, 190, fill: white, stroke: c, lw: 0.7)
  rect(500, 140, 526, 185, fill: white, stroke: c, lw: 0.7)
  pl(((34, 170), (60, 170), (60, 250), (250, 270)), stroke: c, lw: 0.6)
  pl(((500, 160), (470, 160), (470, 282), (270, 282)), stroke: c, lw: 0.6)
  // 底部状态图
  circ(250, 360, 17, fill: white, stroke: c, lw: 0.8)
  circ(250, 372, 17, fill: white, stroke: c, lw: 0.8)
  txt(250, 350, $p_2$, px: 11)
  txt(250, 374, $p_3$, px: 11)
  ell(250, 345, 20, 9, fill: white, stroke: c, lw: 0.7)
  circ(185, 360, 11, fill: white, stroke: c, lw: 0.7)
  circ(315, 360, 11, fill: white, stroke: c, lw: 0.7)
  txt(185, 360, $f_3$, px: 11)
  txt(315, 360, $p_1$, px: 11)
  rect(55, 350, 75, 372, fill: white, stroke: c, lw: 0.7)
  rect(425, 350, 445, 372, fill: white, stroke: c, lw: 0.7)
  pl(((75, 360), (174, 360)), stroke: c, lw: 0.6)
  pl(((196, 360), (230, 350)), stroke: c, lw: 0.6)
  pl(((270, 350), (304, 360)), stroke: c, lw: 0.6)
  pl(((326, 360), (425, 360)), stroke: c, lw: 0.6)
  pl(((425, 372), (330, 388)), stroke: c, lw: 0.6)
  txt(160, 340, $x$, px: 12, style: "italic")
  txt(330, 340, $x$, px: 12, style: "italic")
})
