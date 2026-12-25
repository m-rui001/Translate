// =====================================================================
// 图（第 19 章 图 2）—— 后来 Callixtus 地下墓穴 Area I 阶段（带教宗墓室 L1）
// 原图：pipeline_typst/livedreligion/figures/bo_p422.jpg（787×381）
// 平面图：A 区各墓室/廊道（A、B、C、D、E、F、G、H、I、L1、L2），
// 上方虚线为晚期/现代结构，比例尺 0–50 m，右上指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 787
#set page(width: W * 1cm, height: 381 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let wall = rgb("#2b2b2b")
#let fillg = rgb("#9e9e9e")

#context canvas({
  draw.rect(P(0, 0), P(787, 381), fill: white, stroke: none)

  // 顶部现代结构（虚线）
  draw.line(P(120, 72), P(650, 82), stroke: (paint: wall, thickness: 1pt, dash: "dashed"))
  draw.line(P(80, 90), P(240, 74), stroke: 1pt + wall)
  draw.line(P(240, 74), P(240, 30), stroke: 1pt + wall)

  // Area I 外边界（虚线）
  draw.line(P(220, 96), P(680, 100), P(700, 190), P(676, 316), P(240, 306), P(220, 96),
    stroke: (paint: wall, thickness: 0.8pt, dash: "dashed"))

  // 左侧与底部现代道路（粗双线）
  draw.line(P(14, 330), P(180, 320), stroke: 2pt + wall)
  draw.line(P(14, 344), P(180, 332), stroke: 1pt + wall)
  draw.line(P(140, 10), P(170, 70), stroke: 2pt + wall)
  draw.line(P(154, 10), P(184, 70), stroke: 1pt + wall)
  draw.line(P(20, 60), P(120, 50), stroke: 1.5pt + wall)

  // 主体：横向廊道（A 区，灰色填充）
  draw.rect(P(262, 82), P(700, 96), fill: fillg, stroke: 0.8pt + wall)
  // 竖向墓室 C/D/F/G/H/I
  for (x0, x1, lab, lx) in ((250, 288, "C", 280), (304, 346, "D", 318), (388, 410, "F", 398), (424, 436, "G", 430), (452, 470, "H", 460), (486, 516, "I", 500)) {
    draw.rect(P(x0, 100), P(x1, 310), fill: white, stroke: 1.2pt + wall)
  }
  // 斜向廊道 I1
  draw.line(P(500, 196), P(580, 260), stroke: 2pt + wall)
  draw.line(P(500, 210), P(576, 272), stroke: 1pt + wall)
  draw.circle(P(586, 278), radius: 3.5pt, fill: white, stroke: 1pt + wall)
  // 底部横向廊道 B
  draw.rect(P(258, 302), P(650, 314), fill: fillg, stroke: 0.8pt + wall)
  draw.content(P(588, 300), text(size: 11pt)[B], anchor: "center")
  // 右端 T 形房间
  draw.rect(P(660, 244), P(672, 288), fill: wall, stroke: none)
  draw.rect(P(648, 278), P(688, 288), fill: wall, stroke: none)
  // 上部小墓室 L, L1, L2 与 A
  draw.rect(P(548, 120), P(640, 170), fill: white, stroke: 1.2pt + wall)
  draw.rect(P(594, 78), P(610, 96), fill: fillg, stroke: 0.8pt + wall)
  draw.rect(P(626, 84), P(662, 92), fill: fillg, stroke: 0.8pt + wall)
  // L1, L2 小室（右上与右下）
  draw.line(P(538, 140), P(586, 168), stroke: 0.8pt + wall)
  draw.line(P(538, 140), P(538, 168), stroke: 0.8pt + wall)
  draw.line(P(570, 190), P(606, 180), stroke: 0.8pt + wall)
  draw.line(P(586, 212), P(614, 204), stroke: 0.8pt + wall)
  draw.rect(P(566, 128), P(592, 148), fill: white, stroke: 0.8pt + wall)
  // 上部小结构 A1,A2,A3 等
  draw.rect(P(496, 76), P(540, 96), fill: white, stroke: 0.8pt + wall)
  draw.content(P(660, 116), text(size: 11pt)[A], anchor: "center")

  // 标签
  for (x, y, t) in (
    (242, 196, "C"), (292, 196, "D"), (356, 196, "F"), (412, 196, "G"), (436, 196, "H"), (488, 196, "I"),
    (514, 204, "I#super[1]"), (606, 140, "L"), (508, 72, "A#super[3]"), (540, 72, "A#super[4]"), (570, 72, "A#super[2]"), (598, 72, "A#super[1]"),
    (560, 140, "L#sub[1]"), (592, 196, "L#sub[2]"),
  ) {
    draw.content(P(x, y), text(size: 11pt)[#t], anchor: "center")
  }

  // 比例尺 0–50 m
  draw.line(P(210, 352), P(560, 352), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, "10"), (2, "20"), (3, "30"), (4, "40"), (5, "50m")) {
    let xx = 210 + k * 70
    draw.line(P(xx, 344), P(xx, 360), stroke: 1pt)
    draw.content(P(xx, 334), text(size: 9pt)[#lab], anchor: "center")
  }
  // 指北针
  draw.content(P(700, 300), text(size: 10pt, weight: "bold")[N], anchor: "center")
  draw.line(P(700, 310), P(700, 350), stroke: 1.2pt)
  draw.line(P(700, 310), P(692, 328), stroke: 1.2pt)
  draw.line(P(700, 310), P(708, 328), stroke: 1.2pt)
})
