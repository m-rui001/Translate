// =====================================================================
// 图 9.47 —— 宫殿/城堡建筑平面（编号 1–3）
// 原图：figures/fig_9.47.jpg（540×758）
// 粗黑墙线围合的不规则建筑：北部大厅 7/7a、中央厅 1、南部库房 2、
// 入口 3、附属小室 4/5/6 及斜线填充的阶梯/柱础；附 10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 540
#let H = 758
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c8c8c8")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 2.8pt)

#let wl(x1, y1, x2, y2, th: 3.0) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: th * u * 1cm, cap: "butt"))
#let lab(x, y, s, sz: 8.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 斜线填充块（阶梯/柱础）
#let steps(x1, y1, x2, y2, n: 6) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#efefef"), stroke: thin)
  for i in range(n) { let x = x1 + (i + 0.5) * (x2 - x1) / n; draw.line(P(x, y1), P(x, y2), stroke: thin) }
}
#let hatchpoly(pts) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: rgb("#e4e4e4"), stroke: thin, close: true)
  // 内部斜线裁切近似：画几条短斜线
  let (x0, y0) = pts.at(0)
  for i in range(1, 8) { draw.line(P(x0 + i * 5, y0 + 4), P(x0 + i * 5 + 8, y0 + 16), stroke: (paint: ink, thickness: 0.5pt)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 建筑整体外轮廓（倾斜）
  // 北端（上）
  wl(158, 38, 190, 18, th: 4.0)
  wl(190, 18, 246, 44, th: 4.0)
  wl(246, 44, 286, 62, th: 5.0)
  wl(286, 62, 414, 130, th: 5.0)
  wl(414, 130, 420, 184, th: 5.0)
  wl(420, 184, 470, 210, th: 5.0)
  wl(470, 210, 466, 282, th: 5.0)
  wl(466, 282, 500, 330, th: 5.0)
  wl(500, 330, 494, 420, th: 5.0)
  wl(494, 420, 470, 500, th: 5.0)
  wl(470, 500, 480, 590, th: 5.0)
  wl(480, 590, 458, 650, th: 5.0)
  wl(458, 650, 400, 660, th: 5.0)
  // 南端（下）
  wl(400, 660, 370, 724, th: 3.5)
  wl(370, 724, 250, 700, th: 3.5)
  wl(250, 700, 240, 642, th: 3.5)
  wl(240, 642, 150, 610, th: 3.5)
  wl(150, 610, 140, 560, th: 3.5)
  // 西侧（左）
  wl(140, 560, 150, 470, th: 5.0)
  wl(150, 470, 96, 424, th: 5.0)
  wl(96, 424, 110, 360, th: 5.0)
  wl(110, 360, 60, 330, th: 5.0)
  wl(60, 330, 70, 250, th: 5.0)
  wl(70, 250, 100, 230, th: 4.0)
  wl(100, 230, 104, 130, th: 4.0)
  wl(104, 130, 158, 110, th: 3.5)
  wl(158, 110, 158, 38, th: 3.5)

  // 内部主隔墙
  wl(286, 150, 340, 190, th: 4.0)
  wl(340, 190, 470, 230, th: 4.0)
  wl(210, 240, 320, 250, th: 4.0)
  wl(320, 250, 360, 300, th: 3.0)
  wl(150, 300, 210, 240, th: 3.0)
  wl(360, 300, 430, 320, th: 3.0)
  wl(430, 320, 480, 300, th: 3.0)
  wl(210, 240, 190, 360, th: 3.0)
  wl(190, 360, 150, 470, th: 3.0)
  wl(300, 360, 390, 480, th: 4.0)
  wl(390, 480, 470, 500, th: 4.0)
  wl(300, 360, 280, 520, th: 3.0)
  wl(280, 520, 300, 610, th: 3.0)
  wl(300, 610, 400, 620, th: 3.0)
  wl(400, 620, 480, 590, th: 3.0)
  wl(140, 560, 240, 642, th: 3.0)
  wl(240, 642, 250, 700, th: 3.0)
  // 小室分隔
  wl(360, 220, 420, 250, th: 3.0)
  wl(340, 260, 410, 270, th: 3.0)
  wl(340, 260, 340, 310, th: 3.0)

  // 斜线填充的阶梯/柱础
  steps(165, 262, 210, 302, n: 7)
  steps(110, 204, 140, 240, n: 5)
  steps(260, 290, 300, 330, n: 5)
  hatchpoly(((320, 460), (350, 440), (380, 490), (350, 510)))
  hatchpoly(((320, 460), (300, 490), (340, 520)))
  steps(330, 570, 390, 610, n: 6)
  // 圆形柱/柱础
  draw.circle(P(196, 332), radius: 8 * u, stroke: lw)
  draw.circle(P(242, 498), radius: 6 * u, stroke: thin)
  draw.circle(P(230, 470), radius: 6 * u, stroke: thin)

  // 编号
  lab(330, 370, "1")
  lab(250, 668, "2")
  lab(150, 588, "3")
  lab(452, 360, "4")
  lab(248, 286, "5")
  lab(424, 262, "6")
  lab(210, 164, "7")
  lab(240, 190, "7a")

  // 指北针
  draw.line(P(410, 24), P(410, 4), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(410, 4), P(404, 14), P(410, 12), P(416, 14), close: true, fill: ink, stroke: thin)
  draw.content(P(410, 36), text(size: 7.4pt)[N], anchor: "center")

  // 比例尺 0–10 m
  draw.line(P(20, 736), P(180, 736), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(0, 3) { draw.line(P(20 + i * 80, 730), P(20 + i * 80, 742), stroke: thin) }
  draw.content(P(20, 722), text(size: 7.0pt)[0], anchor: "center")
  draw.content(P(180, 722), text(size: 7.0pt)[10 m], anchor: "center")
})