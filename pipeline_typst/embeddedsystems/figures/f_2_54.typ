// 图 2.54 接收机完整模型：面板、逻辑网络与状态机
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 1126 / 542, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(542, 1126, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  // —— 顶部圆盘（与图 2.53 同）——
  circ(300, 85, 66, fill: white, lw: 1.2)
  for (cx, cy) in ((276, 58), (326, 58), (302, 116)) {
    circ(cx, cy, 16, fill: white, stroke: red, lw: 0.8)
    pl(((cx - 10, cy - 5), (cx + 8, cy - 8), (cx + 10, cy + 3), (cx - 8, cy + 6), (cx - 10, cy - 5)), stroke: yellow, lw: 1.2)
  }
  ln(300, 74, 300, 92, lw: 1.1)
  ln(284, 90, 294, 100, lw: 1.1)
  ln(316, 90, 306, 100, lw: 1.1)
  pl(((210, 18), (244, 18), (250, 48), (216, 48)), close: true, fill: rgb("#c8c8c8"), stroke: ink, lw: 0.8)
  pl(((360, 20), (394, 20), (400, 50), (366, 50)), close: true, fill: rgb("#c8c8c8"), stroke: ink, lw: 0.8)
  rect(276, 168, 326, 196, fill: rgb("#c8c8c8"), stroke: ink, lw: 0.8)

  // —— 中部：三层方框与圆形节点 ——
  let r = 18
  // 圆形节点列
  let mid = (
    (275, 290, $t_3$), (275, 350, $t_2$), (275, 408, $t_1$),
    (275, 466, $f_3$), (275, 522, $f_2$), (275, 578, $f_1$),
    (275, 650, $e_1$), (275, 708, $e_2$), (275, 766, $e_3$),
  )
  for m in mid {
    circ(m.at(0), m.at(1), r, fill: white, stroke: c, lw: 0.9)
    txt(m.at(0) + 28, m.at(1) - 8, m.at(2), px: 24, style: "italic")
  }
  // 左右方框
  rect(20, 430, 58, 478, fill: white, stroke: c, lw: 0.9)
  rect(96, 480, 134, 528, fill: white, stroke: c, lw: 0.9)
  rect(170, 522, 208, 570, fill: white, stroke: c, lw: 0.9)
  rect(500, 430, 538, 478, fill: white, stroke: c, lw: 0.9)
  rect(424, 480, 462, 528, fill: white, stroke: c, lw: 0.9)
  rect(348, 522, 386, 570, fill: white, stroke: c, lw: 0.9)
  // 连线
  pl(((20, 290), (257, 290)), stroke: c, lw: 0.8)
  arr(257, 290, 257, 290, col: c, lw: 0.8, scale: 0.2)
  pl(((96, 350), (257, 350)), stroke: c, lw: 0.8)
  arr(257, 350, 257, 350, col: c, lw: 0.8, scale: 0.2)
  pl(((170, 408), (257, 408)), stroke: c, lw: 0.8)
  arr(257, 408, 257, 408, col: c, lw: 0.8, scale: 0.2)
  arr(58, 454, 96, 504, col: c, lw: 0.8, scale: 0.25)
  arr(134, 504, 170, 546, col: c, lw: 0.8, scale: 0.25)
  arr(208, 546, 257, 546, col: c, lw: 0.8, scale: 0.25)
  arr(538, 454, 500, 504, col: c, lw: 0.8, scale: 0.25)
  arr(462, 504, 424, 546, col: c, lw: 0.8, scale: 0.25)
  arr(386, 546, 293, 546, col: c, lw: 0.8, scale: 0.25)
  // 反馈线
  pl(((275, 650), (58, 650), (58, 480)), stroke: c, lw: 0.8)
  pl(((275, 708), (134, 708), (134, 530)), stroke: c, lw: 0.8)
  pl(((275, 766), (58, 766), (58, 660)), stroke: c, lw: 0.8)
  arr(58, 480, 58, 480, col: c, lw: 0.8, scale: 0.2)

  // —— 底部状态机 ——
  let c2 = rgb("#2b4fa8")
  // 三个椭圆/圆 + 两个方框
  ell(300, 880, 46, 40, fill: white, stroke: c2, lw: 0.9)
  circ(300, 884, 42, fill: white, stroke: c2, lw: 0.9)
  circ(300, 918, 42, fill: white, stroke: c2, lw: 0.9)
  circ(300, 996, 40, fill: white, stroke: c2, lw: 0.9)
  circ(300, 1070, 40, fill: white, stroke: c2, lw: 0.9)
  txt(300, 884, $p_2$, px: 20)
  txt(300, 918, $p_3$, px: 20)
  txt(300, 996, $f_3$, px: 20)
  txt(300, 1070, $p_1$, px: 20)
  rect(76, 950, 118, 1000, fill: white, stroke: c2, lw: 0.9)
  rect(482, 950, 524, 1000, fill: white, stroke: c2, lw: 0.9)
  // 连接与标签
  pl(((80, 880), (250, 880)), stroke: c2, lw: 0.8)
  txt(160, 862, $x$, px: 20, style: "italic")
  pl(((350, 880), (500, 880), (500, 948)), stroke: c2, lw: 0.8)
  txt(440, 862, $x$, px: 20, style: "italic")
  arr(500, 948, 500, 944, col: c2, lw: 0.8, scale: 0.25)
  pl(((76, 976), (260, 976)), stroke: c2, lw: 0.8)
  txt(160, 956, $l(x)$, px: 20, style: "italic")
  txt(160, 994, $r(x)$, px: 20, style: "italic")
  pl(((340, 996), (482, 976)), stroke: c2, lw: 0.8)
  txt(420, 956, $l(x)$, px: 20, style: "italic")
  txt(420, 994, $r(x)$, px: 20, style: "italic")
  txt(60, 976, $v$, px: 22, style: "italic")
  txt(520, 976, $u$, px: 22, style: "italic")
  arr(300, 1060, 300, 1040, col: c2, lw: 0.8, scale: 0.25)
  arr(300, 1034, 300, 1036, col: c2, lw: 0.8, scale: 0.25)
  txt(300, 1024, $f$, px: 20, style: "italic")
  pl(((482, 1000), (482, 1070), (342, 1070)), stroke: c2, lw: 0.8)
  arr(342, 1070, 338, 1070, col: c2, lw: 0.8, scale: 0.25)
  pl(((258, 1070), (76, 1070), (76, 1002)), stroke: c2, lw: 0.8)
  arr(76, 1002, 76, 998, col: c2, lw: 0.8, scale: 0.25)
  txt(160, 1090, $e$, px: 20, style: "italic")
  txt(160, 1068, $x$, px: 20, style: "italic")
  txt(420, 1068, $x$, px: 20, style: "italic")
  txt(300, 848, $t$, px: 22, style: "italic")
})
