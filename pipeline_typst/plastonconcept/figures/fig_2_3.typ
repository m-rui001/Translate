// =====================================================================
// 图 2.3 —— HCP 晶格中位错/塑变子形核的初始态、鞍点与终态示意
// 原图：figures/fig_2_3.png（886×484）
// 三面板分别为 Initial / Saddle point / Final；绿色与黑色球表示两类原子层，
// 红色点线为滑移/形变四边形，黑色点线 A–B 与绿色点线 C–D 为原子迁移路径。
// 右下角给出坐标轴 y[1̄011]、z[101̄2]、x[1̄21̄0]。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 886
#let H = 484
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 10pt, lang: "en")

#let c-red = rgb("#d62727")

// 带高光的球（kind: "green" 或 "black"）
#let ball(x, y, kind) = {
  if kind == "g" {
    circ(x, y, 17.5, fill: rgb("#3fae45"), stroke: rgb("#2f8f38") + 0.8pt)
    circ(x - 5.0, y - 5.5, 9.8, fill: rgb("#7dd584"), stroke: none)
    circ(x - 7.0, y - 7.8, 4.0, fill: rgb("#b2ecb6"), stroke: none)
  } else {
    circ(x, y, 17.5, fill: rgb("#1c1c1c"), stroke: black + 0.8pt)
    circ(x - 5.0, y - 5.5, 9.5, fill: rgb("#5c5c5c"), stroke: none)
    circ(x - 6.8, y - 7.6, 3.6, fill: rgb("#9a9a9a"), stroke: none)
  }
}

// 平移整组点阵（dx, dy）
#let shift(pts, dx, dy) = pts.map(p => (p.at(0) + dx, p.at(1) + dy, p.at(2)))

// 原子列表（x, y, kind）
#let p1-atoms = (
  (38, 43, "g"), (97, 43, "b"), (161, 43, "g"), (223, 43, "b"), (280, 43, "g"),
  (79, 100, "g"), (139, 100, "b"), (203, 100, "g"), (264, 100, "b"),
  (38, 158, "g"), (98, 158, "b"), (162, 158, "g"), (223, 158, "b"), (280, 158, "g"),
  (79, 215, "g"), (139, 215, "b"), (203, 215, "g"), (264, 215, "b"),
  (38, 272, "g"), (98, 272, "b"), (162, 272, "g"), (223, 272, "b"), (280, 272, "g"),
)

#let p2-atoms = (
  (323, 37, "g"), (378, 37, "b"), (441, 37, "g"), (501, 37, "b"), (562, 37, "g"),
  (370, 93, "g"), (430, 93, "b"), (492, 93, "g"), (552, 93, "b"),
  (325, 156, "g"), (382, 156, "b"), (445, 156, "g"), (504, 156, "b"), (565, 156, "g"),
  (375, 211, "g"), (434, 211, "b"), (494, 211, "g"), (555, 211, "b"),
  (329, 272, "g"), (386, 272, "b"), (448, 272, "g"), (508, 272, "b"), (567, 272, "g"),
)

// 终态：原子位置发生局部位移（D 附近）
#let p3-atoms = (
  (580, 35, "g"), (650, 28, "b"), (717, 36, "g"), (778, 22, "b"), (839, 31, "g"),
  (585, 90, "g"), (640, 88, "g"), (701, 93, "b"), (763, 78, "g"), (825, 88, "b"),
  (565, 153, "g"), (612, 173, "g"), (661, 149, "b"), (725, 165, "g"), (784, 141, "b"), (847, 157, "g"),
  (603, 215, "b"), (667, 211, "g"), (727, 233, "b"), (789, 204, "g"), (848, 225, "b"),
  (567, 271, "g"), (628, 285, "g"), (667, 272, "b"), (730, 292, "g"), (792, 273, "b"), (853, 280, "g"),
)

// 绘制一组原子
#let draw-atoms(atoms) = {
  for a in atoms {
    ball(a.at(0), a.at(1), a.at(2))
  }
}

// 点线
#let dotline(a, b, col, w: 1.8pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: col, thickness: w, dash: (2.0pt, 2.2pt)))
}

// 晶格字母标记（黑/绿球上的白色粗体字母）
#let label-letter(x, y, ch) = {
  txt(x, y, smallcaps(ch), size: 13pt, fill: white, weight: "bold")
}

// 面板：原子 + 路径 + 字母
#let panel(atoms, t, r, b, bl, a, c, d) = {
  draw-atoms(atoms)
  // 红色形变四边形
  dotline(t, r, c-red)
  dotline(r, b, c-red)
  dotline(b, bl, c-red)
  dotline(bl, t, c-red)
  // 迁移路径 A–B（黑）与 C–D（绿）
  dotline(a, bl, black)
  dotline(c, d, rgb("#1d9a57"))
  // 字母
  label-letter(a.at(0), a.at(1), "A")
  label-letter(bl.at(0), bl.at(1), "B")
  label-letter(c.at(0), c.at(1), "C")
  label-letter(d.at(0), d.at(1), "D")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 三个状态面板 ----------
  panel(p1-atoms, (97, 43), (223, 158), (223, 272), (98, 158), (139, 100), (162, 158), (203, 215))
  panel(p2-atoms, (378, 37), (504, 156), (508, 272), (382, 156), (430, 93), (445, 156), (494, 211))
  panel(p3-atoms, (650, 28), (784, 141), (792, 273), (661, 149), (701, 93), (725, 165), (789, 204))

  // 面板标题
  txt(155, 335, [初始], size: 15pt)
  txt(445, 335, [鞍点], size: 15pt)
  txt(735, 335, [终态], size: 15pt)

  // ---------- 右下角坐标轴 ----------
  // 圆圈内叉号（垂直于图面的 x 轴）
  circ(746, 404, 11.5, fill: white, stroke: black + 1.3pt)
  draw.line(P(738, 396), P(754, 412), stroke: black + 1.3pt)
  draw.line(P(754, 396), P(738, 412), stroke: black + 1.3pt)
  // 两个面内轴箭头
  arrow((735, 392), (706, 371), stroke: black + 1.3pt, fill: black, head: 11, wing: 4.5)
  arrow((757, 392), (782, 371), stroke: black + 1.3pt, fill: black, head: 11, wing: 4.5)
  // 轴标签
  txt(690, 366, [$y[overline(1)011]$], size: 11pt)
  txt(808, 358, [$z[10bar(1)2]$], size: 11pt)
  txt(742, 452, [$x[overline(1)2bar(1)0]$], size: 11pt)
})
