// ============================================================
// 图 10-6：推导折射光线锥的几何设置（示意重绘）
// 含倾斜界面、入射锥（d、d^u、d^s）、折射带红区、法线 n/n'/n''、
// 沿界面方向的 m 与各交点 P^s、P^u、P、P^d 及角度 β。
// 坐标沿用原图 849×467 像素。
// ============================================================
#set page(width: 849pt, height: 467pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue-bg = rgb(150, 200, 236)
#let redcone = rgb(228, 115, 115)
#let graycone = rgb(205, 205, 205)
#let green-ink = rgb(120, 155, 25)
#let red-ink = rgb(210, 40, 50)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 467), fill: white, stroke: none)

  // 蓝色介质（界面为斜线，近似用多边形）
  draw.line(
    ..(P(40, 262), P(752, 268), P(812, 430), P(40, 430)),
    close: true, fill: blue-bg, stroke: none,
  )
  // 倾斜界面（黑线）
  draw.line(P(40, 262), P(752, 268), stroke: 2.4pt + black)
  // 界面上方向右的 m 箭头
  draw.line(P(560, 258), P(692, 262), stroke: 2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.content(P(700, 254), anchor: "west", text(size: 18pt, style: "italic")[$m$])

  // 入射灰锥（左上）
  draw.line(..(P(62, 52), P(176, 168), P(140, 246), P(104, 190)),
    close: true, fill: graycone, stroke: 1.4pt + black)
  // 入射方向箭头 d
  draw.line(P(70, 70), P(210, 218), stroke: 1.6pt + black)
  draw.content(P(158, 122), anchor: "center", text(size: 16pt)[$d^s$])
  // 中心入射箭头（指向 P）
  draw.line(P(80, 78), P(500, 252), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(360, 148), anchor: "center", text(size: 16pt)[$d$])
  // 下边界光线箭头 d^u
  draw.line(P(96, 112), P(350, 258), stroke: 1.2pt + black)
  draw.content(P(160, 176), anchor: "center", text(size: 15pt)[$d^u$])

  // 折射红色带（从界面 P 附近向下）
  draw.line(
    ..(P(392, 272), P(580, 262), P(690, 430), P(438, 430)),
    close: true, fill: redcone, stroke: 1.2pt + black,
  )
  // 红色带内三条方向箭头
  draw.line(P(470, 280), P(558, 394), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(510, 274), P(620, 410), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(540, 268), P(660, 420), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(498, 398), anchor: "center", text(size: 15pt)[$t^s$])
  draw.content(P(582, 380), anchor: "center", text(size: 15pt)[$t$])
  draw.content(P(642, 388), anchor: "center", text(size: 15pt)[$t^u$])

  // 法线：n'（绿，左）、n（红虚线，中）、n''（绿，右）
  draw.line(P(350, 190), P(350, 322), stroke: 2pt + green-ink, mark: (end: "stealth", scale: 0.6, fill: green-ink))
  draw.line(P(350, 320), P(350, 190), stroke: 2pt + green-ink, mark: (end: "stealth", scale: 0.6, fill: green-ink))
  draw.content(P(360, 174), anchor: "west", text(size: 17pt)[$n'$])
  draw.line(P(492, 184), P(418, 302), stroke: (paint: red-ink, thickness: 1.5pt, dash: "dashed"))
  draw.content(P(482, 172), anchor: "west", text(size: 17pt)[$n$])
  draw.line(P(612, 178), P(612, 312), stroke: 2pt + green-ink, mark: (end: "stealth", scale: 0.6, fill: green-ink))
  draw.content(P(622, 162), anchor: "west", text(size: 17pt)[$n''$])

  // 角度 β 弧与标签（n' 与 n'' 附近）
  draw.line(P(350, 230), P(382, 226), stroke: 1pt + black)
  draw.content(P(392, 216), anchor: "center", text(size: 15pt)[$β$])
  draw.line(P(612, 216), P(644, 214), stroke: 1pt + black)
  draw.content(P(654, 208), anchor: "center", text(size: 15pt)[$β$])

  // 交点 P^s、P^u、P、P^d 及标签
  for (px, py, lab, lx, ly) in (
    (350, 262, $P^s$, 316, 258), (470, 260, $P^u$, 476, 242),
    (510, 258, $P$, 522, 236), (425, 290, $P^d$, 360, 310),
  ) {
    draw.circle(P(px, py), radius: 3.5, fill: black, stroke: none)
    draw.content(P(lx, ly), anchor: "center", text(size: 16pt)[#lab])
  }
  // 宽度 w^d、w^u 标注（沿界面）
  draw.line(P(400, 286), P(440, 330), stroke: 1pt + black, mark: (start: "stealth", end: "stealth", scale: 0.5, fill: black))
  draw.content(P(402, 326), anchor: "center", text(size: 14pt)[$w^d$])
  draw.line(P(455, 272), P(495, 318), stroke: 1pt + black, mark: (start: "stealth", end: "stealth", scale: 0.5, fill: black))
  draw.content(P(498, 300), anchor: "center", text(size: 14pt)[$w^u$])

  // 底部绿色分隔线
  draw.line(P(14, 450), P(836, 450), stroke: 4pt + rgb(0, 71, 49))
})
