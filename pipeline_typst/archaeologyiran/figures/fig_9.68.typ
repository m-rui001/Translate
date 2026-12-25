// =====================================================================
// 图 9.68 —— 铁器时代小型建筑平面（编号 1–7）
// 原图：figures/fig_9.68.jpg（232×382）
// 粗黑墙线表示的石/泥砖墙，内部编号 1–7；1 号为带阶梯/柱础的
// 主室，2、3 为南部附属空间，4–7 为外围台地/通道。附 10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 232
#let H = 382
#let u = 8.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c9c9c9")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 2.2pt)

#let wl(x1, y1, x2, y2, th: 3.0) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: th * u * 1cm, cap: "butt"))
#let lab(x, y, s, sz: 7.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 柱础/阶梯（斜线）
#let stairs(x1, y1, x2, y2, n: 5) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#f0f0f0"), stroke: thin)
  for i in range(n) { let x = x1 + (i + 0.5) * (x2 - x1) / n; draw.line(P(x, y1), P(x, y2), stroke: thin) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 台地外缘（浅灰折线）
  draw.line(P(20, 30), P(36, 26), P(60, 14), P(100, 16), P(134, 10), P(150, 26), P(186, 92), P(206, 150), P(216, 220), P(226, 300), P(228, 350), P(200, 352), P(188, 330), P(176, 356), P(144, 350), P(130, 336), P(100, 330), P(70, 310), P(50, 280), P(30, 220), P(24, 150), P(28, 78), close: true, stroke: (paint: ink, thickness: 0.6pt), fill: rgb("#f7f7f7"))

  // 主建筑外墙（粗黑）
  // 西侧长墙
  wl(50, 100, 54, 296, th: 4.5)
  wl(54, 296, 128, 300, th: 4.5)
  wl(128, 300, 136, 272, th: 4.5)
  // 北墙
  wl(50, 100, 80, 96, th: 4.5)
  wl(80, 96, 116, 108, th: 4.5)
  wl(116, 108, 136, 136, th: 4.5)
  // 东墙
  wl(136, 136, 178, 132, th: 4.5)
  wl(178, 132, 204, 186, th: 4.5)
  wl(204, 186, 204, 248, th: 4.5)
  wl(204, 248, 176, 286, th: 4.5)
  wl(176, 286, 150, 300, th: 4.5)
  wl(150, 300, 128, 300, th: 4.5)
  wl(128, 300, 136, 272, th: 4.5)
  // 内部隔墙
  wl(80, 96, 116, 108, th: 2.4)
  wl(50, 160, 90, 158, th: 3.0)
  wl(90, 158, 96, 180, th: 3.0)
  wl(96, 180, 60, 190, th: 3.0)
  wl(60, 190, 54, 250, th: 3.0)
  wl(96, 180, 136, 190, th: 3.0)
  wl(136, 190, 150, 220, th: 3.0)
  wl(150, 220, 128, 246, th: 3.0)
  wl(128, 246, 90, 232, th: 3.0)
  wl(90, 232, 54, 250, th: 3.0)
  wl(136, 136, 136, 190, th: 3.0)
  wl(136, 190, 178, 132, th: 3.0)
  wl(150, 220, 176, 286, th: 2.4)
  // 南部小室（灰色）
  draw.line(P(136, 272), P(150, 300), P(176, 286), P(196, 320), P(180, 344), P(144, 330), P(128, 300), close: true, fill: gray, stroke: thin)
  wl(144, 300, 170, 340, th: 2.0)
  // 门道缺口
  draw.line(P(54, 150), P(70, 150), stroke: (paint: white, thickness: 3.0pt))
  draw.line(P(204, 210), P(204, 225), stroke: (paint: white, thickness: 3.0pt))
  // 阶梯/柱础
  stairs(60, 156, 82, 172, n: 5)
  // 中央菱形柱础/祭坛
  draw.line(P(80, 258), P(98, 240), P(116, 258), P(98, 276), close: true, fill: rgb("#efefef"), stroke: lw)
  draw.line(P(90, 258), P(98, 250), P(106, 258), P(98, 266), close: true, stroke: thin)
  // 南北小圆/孔
  draw.circle(P(86, 66), radius: 4 * u, stroke: thin)
  draw.circle(P(112, 72), radius: 4 * u, stroke: thin)
  draw.circle(P(100, 200), radius: 6 * u, stroke: lw)
  draw.circle(P(198, 260), radius: 5 * u, stroke: thin)

  // 编号
  lab(100, 204, "1")
  lab(120, 350, "2")
  lab(68, 310, "3")
  lab(180, 180, "4")
  lab(86, 140, "5")
  lab(160, 260, "6")
  lab(100, 62, "7")
  lab(184, 304, "7a")

  // 指北针
  draw.line(P(210, 32), P(210, 12), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(210, 12), P(204, 22), P(210, 20), P(216, 22), close: true, fill: ink, stroke: thin)
  draw.content(P(210, 44), text(size: 7.0pt)[N], anchor: "center")

  // 比例尺 0–10 m
  draw.line(P(18, 368), P(110, 368), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(0, 3) { draw.line(P(18 + i * 46, 362), P(18 + i * 46, 374), stroke: thin) }
  draw.content(P(18, 354), text(size: 6.2pt)[0], anchor: "center")
  draw.content(P(110, 354), text(size: 6.2pt)[10 m], anchor: "center")
})