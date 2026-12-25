// 图 2.10 碳骨架、结构异构体与几何异构体（顺反异构）
#import "_kit.typ": *

#fig(951, 629, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4071
  let blue = rgb(20, 40, 220)
  let red = rgb(235, 20, 20)
  let pur = rgb(230, 40, 200)
  txt(P(455, 38), "C 骨架、异构体和形状多样性", size: fs(46), weight: "bold")
  // ===== 上半：C4H10 结构异构体 =====
  txt(P(95, 105), "C₄H₁₀", size: fs(56), weight: "bold")
  // 正丁烷：H-C-C-C-C-H
  let fc(x, y, sub: none, body: "C") = {
    txt(P(x, y), body, size: fs(44), weight: "bold")
  }
  let bond(x1, y1, x2, y2) = {
    seg(P(x1, y1), P(x2, y2), lw: 3pt, color: black)
  }
  // 正丁烷主链 x=290,390,490,590 y=130
  let bb1 = (290, 390, 490, 590); let by1 = 130
  for x in bb1 { txt(P(x, by1), "C", size: fs(46), weight: "bold") }
  for k in range(3) { bond(bb1.at(k) + 20, by1, bb1.at(k + 1) - 20, by1) }
  // 两端 H
  txt(P(225, by1), "H", size: fs(46), weight: "bold"); bond(245, by1, 262, by1)
  txt(P(645, by1), "H", size: fs(46), weight: "bold"); bond(618, by1, 628, by1)
  // 上下 H 与竖键
  for x in bb1 {
    txt(P(x, by1 - 62), "H", size: fs(46), weight: "bold"); bond(x, by1 - 46, x, by1 - 28)
    txt(P(x, by1 + 62), "H", size: fs(46), weight: "bold"); bond(x, by1 + 28, x, by1 + 46)
  }
  txt(P(660, 145), "vs", size: fs(46), weight: "bold", style: "italic")
  // 异丁烷：H-C(H)-C(H)-C(H)-H 带支链
  let bb2 = (760, 860, 950); let by2 = 130
  for x in bb2 { txt(P(x, by2), "C", size: fs(46), weight: "bold") }
  for k in range(2) { bond(bb2.at(k) + 20, by2, bb2.at(k + 1) - 20, by2) }
  txt(P(695, by2), "H", size: fs(46), weight: "bold"); bond(715, by2, 735, by2)
  txt(P(1010, by2), "H", size: fs(46), weight: "bold"); bond(972, by2, 985, by2)
  // 上 H
  for x in bb2 {
    txt(P(x, by2 - 62), "H", size: fs(46), weight: "bold"); bond(x, by2 - 46, x, by2 - 28)
  }
  // 下 H（只有中间碳有）
  txt(P(860, by2 + 62), "H", size: fs(46), weight: "bold"); bond(860, by2 + 28, 860, by2 + 46)
  // 支链 C + H（向下）
  bond(860, by2 + 48, 860, by2 + 96)
  txt(P(860, by2 + 122), "C", size: fs(46), weight: "bold")
  txt(P(860, by2 + 185), "H", size: fs(46), weight: "bold"); bond(860, by2 + 142, 860, by2 + 160)
  txt(P(785, by2 + 122), "H", size: fs(46), weight: "bold"); bond(805, by2 + 118, 832, by2 + 118)
  txt(P(935, by2 + 122), "H", size: fs(46), weight: "bold"); bond(888, by2 + 118, 915, by2 + 118)
  txt(P(445, 300), "结构异构体", size: fs(48), weight: "bold", fill: blue, style: "italic")
  // 分隔线
  seg(P(25, 335), P(930, 335), lw: 3pt, color: black)
  // ===== 下半：C4H8 几何异构 =====
  txt(P(92, 390), "C₄H₈", size: fs(56), weight: "bold")
  // 反式：H-C-C=C-C-H
  let rx = (240, 330, 465, 585); let ry = 440
  txt(P(rx.at(0), ry), "C", size: fs(46), weight: "bold")
  txt(P(rx.at(3), ry), "C", size: fs(46), weight: "bold")
  txt(P(rx.at(1), ry), "C", size: fs(46), weight: "bold")
  txt(P(rx.at(2), ry), "C", size: fs(46), weight: "bold")
  bond(rx.at(0) + 20, ry, rx.at(1) - 20, ry)
  bond(rx.at(1) + 20, ry, rx.at(2) - 26, ry - 8)
  bond(rx.at(1) + 20, ry + 8, rx.at(2) - 26, ry + 2)
  bond(rx.at(2) + 22, ry, rx.at(3) - 20, ry)
  txt(P(180, ry), "H", size: fs(46), weight: "bold"); bond(200, ry, rx.at(0) - 22, ry)
  txt(P(rx.at(3) + 55, ry), "H", size: fs(46), weight: "bold"); bond(rx.at(3) + 22, ry, rx.at(3) + 36, ry)
  // 反式取代基
  // C1 上下 H
  txt(P(rx.at(0), ry - 60), "H", size: fs(46), weight: "bold"); bond(rx.at(0), ry - 42, rx.at(0), ry - 25)
  txt(P(rx.at(0), ry + 60), "H", size: fs(46), weight: "bold"); bond(rx.at(0), ry + 25, rx.at(0), ry + 42)
  // C2 上 H 圈
  txt(P(rx.at(1), ry - 60), "H", size: fs(46), weight: "bold", fill: blue)
  bond(rx.at(1), ry - 42, rx.at(1), ry - 25)
  // C3 下 H 圈
  txt(P(rx.at(2), ry + 60), "H", size: fs(46), weight: "bold", fill: blue)
  bond(rx.at(2), ry + 25, rx.at(2), ry + 42)
  // C4 上下 H
  txt(P(rx.at(3), ry - 60), "H", size: fs(46), weight: "bold"); bond(rx.at(3), ry - 42, rx.at(3), ry - 25)
  txt(P(rx.at(3), ry + 60), "H", size: fs(46), weight: "bold"); bond(rx.at(3), ry + 25, rx.at(3), ry + 42)
  // 粉色圈
  for (x, y) in ((rx.at(1), ry - 60), (rx.at(2), ry + 60)) {
    oval(P(x, y), 37, 38, fill: none, color: pur, lw: 4pt)
  }
  txt(P(580, 440), "vs", size: fs(46), weight: "bold", style: "italic")
  // 顺式
  let sx = (700, 795, 930, 1050); let sy = 440
  for x in sx { txt(P(x, sy), "C", size: fs(46), weight: "bold") }
  bond(sx.at(0) + 20, sy, sx.at(1) - 20, sy)
  bond(sx.at(1) + 20, sy, sx.at(2) - 26, sy - 8)
  bond(sx.at(1) + 20, sy + 8, sx.at(2) - 26, sy + 2)
  bond(sx.at(2) + 22, sy, sx.at(3) - 20, sy)
  txt(P(650, sy), "H", size: fs(46), weight: "bold"); bond(668, sy, sx.at(0) - 22, sy)
  txt(P(sx.at(3) + 55, sy), "H", size: fs(46), weight: "bold"); bond(sx.at(3) + 22, sy, sx.at(3) + 36, sy)
  // C1
  txt(P(sx.at(0), sy - 60), "H", size: fs(46), weight: "bold"); bond(sx.at(0), sy - 42, sx.at(0), sy - 25)
  txt(P(sx.at(0), sy + 60), "H", size: fs(46), weight: "bold"); bond(sx.at(0), sy + 25, sx.at(0), sy + 42)
  // C2 上 H 圈
  txt(P(sx.at(1), sy - 60), "H", size: fs(46), weight: "bold", fill: blue); bond(sx.at(1), sy - 42, sx.at(1), sy - 25)
  // C3 上 H 圈
  txt(P(sx.at(2), sy - 60), "H", size: fs(46), weight: "bold", fill: blue); bond(sx.at(2), sy - 42, sx.at(2), sy - 25)
  // C4
  txt(P(sx.at(3), sy - 60), "H", size: fs(46), weight: "bold"); bond(sx.at(3), sy - 42, sx.at(3), sy - 25)
  txt(P(sx.at(3), sy + 60), "H", size: fs(46), weight: "bold"); bond(sx.at(3), sy + 25, sx.at(3), sy + 42)
  for (x, y) in ((sx.at(1), sy - 60), (sx.at(2), sy - 60)) {
    oval(P(x, y), 37, 38, fill: none, color: pur, lw: 4pt)
  }
  // 下方标签
  txt(P(395, 520), "反式", size: fs(44), weight: "bold", fill: red, style: "italic")
  txt(P(850, 520), "顺式", size: fs(44), weight: "bold", fill: red, style: "italic")
  txt(P(475, 590), "几何异构体（双键周围）", size: fs(44), weight: "bold", fill: blue, style: "italic")
})
