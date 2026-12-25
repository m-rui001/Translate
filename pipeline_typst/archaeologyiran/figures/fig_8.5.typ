// =====================================================================
// 图 8.5 —— 苏萨第二阶段房址平面（S201–S208）
// 原图：figures/fig_8.5.jpg（364×382）
// 灰墙围合的小型院落/房间，房间号 S201–S208；标明门道、灶/灰坑
// 与高程点；下方为 0–5 m 比例尺与指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 364
#let H = 382
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = rgb("#6f6f6f")
#let floor = rgb("#e6e6e6")
#let thin = (paint: ink, thickness: 0.5pt)

#let wl(x1, y1, x2, y2, th: 6) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: wall, thickness: th * u * 1cm, cap: "butt"))
#let fill(pts, col: floor) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: col, stroke: none, close: true)
#let tag(x, y, s, w: 18) = {
  draw.rect(P(x - w / 2, y - 5), P(x + w / 2, y + 5), fill: white, stroke: thin)
  draw.content(P(x, y), text(size: 5.4pt)[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 房间地面底色 =================
  fill(((28, 28), (110, 24), (112, 120), (30, 122)))
  fill(((124, 24), (212, 26), (214, 116), (124, 120)))
  fill(((226, 30), (322, 34), (326, 132), (228, 128)))
  fill(((28, 136), (112, 134), (116, 230), (30, 236)))
  fill(((126, 136), (220, 138), (222, 232), (128, 230)))
  fill(((234, 144), (326, 146), (330, 246), (236, 242)))
  fill(((30, 246), (120, 244), (124, 330), (32, 334)))
  fill(((134, 246), (230, 248), (232, 324), (136, 326)))
  fill(((244, 256), (330, 258), (332, 336), (246, 334)))

  // ================= 墙体 =================
  wl(28, 28, 212, 26, th: 7); wl(212, 26, 322, 32, th: 7)
  wl(28, 28, 30, 334, th: 7)
  wl(322, 32, 330, 336, th: 7)
  wl(30, 334, 332, 336, th: 7)
  // 横墙
  wl(30, 122, 112, 120, th: 5); wl(124, 120, 214, 116, th: 5); wl(228, 130, 326, 132, th: 5)
  wl(30, 236, 116, 230, th: 5); wl(128, 230, 222, 232, th: 5); wl(236, 242, 330, 246, th: 5)
  wl(32, 246, 120, 244, th: 4); wl(136, 246, 230, 248, th: 4); wl(246, 256, 332, 258, th: 4)
  // 竖墙
  wl(112, 26, 112, 120, th: 5); wl(124, 24, 124, 120, th: 5)
  wl(212, 26, 214, 116, th: 5); wl(226, 30, 228, 130, th: 5)
  wl(112, 136, 112, 230, th: 5); wl(126, 136, 126, 230, th: 5)
  wl(220, 138, 222, 232, th: 5); wl(234, 144, 236, 242, th: 5)
  wl(120, 246, 120, 330, th: 4); wl(134, 246, 136, 326, th: 4)
  wl(230, 248, 232, 324, th: 4); wl(244, 256, 246, 334, th: 4)
  // 门道开口（白色打断）
  for (x, y, dx, dy) in ((60, 121, 18, 0), (170, 118, 16, 0), (270, 131, 14, 0), (170, 231, 18, 0), (280, 244, 14, 0), (112, 180, 0, 16), (222, 190, 0, 16), (120, 290, 0, 14), (230, 288, 0, 14)) {
    draw.line(P(x, y), P(x + dx, y + dy), stroke: (paint: white, thickness: 3.2pt))
  }
  // 小灶/灰坑
  for (x, y, r) in ((64, 78, 12), (160, 66, 14), (270, 82, 12), (170, 180, 12), (285, 196, 11), (72, 286, 12), (180, 286, 10)) {
    draw.circle(P(x, y), radius: r * u, stroke: thin, fill: rgb("#d0d0d0"))
  }

  // 房间编号
  for (x, y, s) in ((60, 40, "S201"), (160, 40, "S202"), (270, 50, "S203"), (60, 160, "S204"), (160, 160, "S205"), (270, 170, "S206"), (60, 280, "S207"), (160, 280, "S208")) {
    tag(x, y, s, w: 20)
  }
  // 高程点
  for (x, y) in ((100, 100), (250, 110), (150, 210), (300, 280)) {
    draw.line(P(x - 3, y - 3), P(x + 3, y + 3), stroke: thin)
    draw.line(P(x - 3, y + 3), P(x + 3, y - 3), stroke: thin)
  }
  // 指北针
  draw.line(P(340, 50), P(340, 26), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(340, 26), P(334, 36), P(340, 34), P(346, 36), close: true, fill: ink, stroke: thin)
  draw.content(P(340, 60), text(size: 6.4pt)[N], anchor: "center")
  // 比例尺 0–5 m
  draw.line(P(260, 360), P(340, 360), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(0, 3) { draw.line(P(260 + i * 40, 355), P(260 + i * 40, 365), stroke: thin) }
  draw.content(P(260, 346), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(340, 346), text(size: 5.6pt)[5 m], anchor: "center")
})