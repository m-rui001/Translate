// =====================================================================
// 图 8.4 —— 苏萨第一阶段/第二阶段火工设施平面
// 原图：figures/fig_8.4.jpg（363×382）
// 灰色为灰坑/堆土与墙体，棕色为火工设施（Pyrotechnological
// Installation，Phase III/IV）；标注房间 S401/1–S412、Phase III、比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 363
#let H = 382
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#8f8f8f")
#let dgray = rgb("#5f5f5f")
#let brown = rgb("#b07a45")
#let thin = (paint: ink, thickness: 0.45pt)

#let blob(pts, col: gray) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: col, stroke: thin, close: true)
#let tag(x, y, s, w: 16, h: 11) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: thin)
  draw.content(P(x, y), text(size: 5.4pt)[#s], anchor: "center")
}
#let lab(x, y, s, sz: 6.2pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色土丘/堆积区
  blob(((30, 20), (110, 12), (160, 30), (180, 70), (150, 100), (90, 96), (45, 72)), col: rgb("#a0a0a0"))
  blob(((190, 30), (280, 22), (330, 50), (336, 110), (270, 130), (210, 110)), col: rgb("#a0a0a0"))
  blob(((40, 120), (130, 110), (170, 150), (160, 250), (90, 300), (40, 260)), col: rgb("#b0b0b0"))
  blob(((190, 140), (300, 130), (330, 190), (300, 270), (220, 290), (180, 230)), col: rgb("#a8a8a8"))
  blob(((40, 290), (150, 270), (220, 300), (200, 350), (90, 356)), col: rgb("#b8b8b8"))

  // 深灰小坑/墙
  for (x, y, w, h) in ((80, 50, 22, 18), (140, 60, 18, 22), (240, 70, 26, 18), (290, 160, 20, 24), (100, 180, 22, 24), (240, 220, 24, 20), (70, 320, 20, 18), (170, 320, 26, 16)) {
    draw.circle(P(x, y), radius: (w * u, h * u), fill: dgray, stroke: thin)
  }

  // 棕色火工设施（Phase III / IV）
  // 上方两个
  draw.line(P(70, 38), P(120, 32), P(140, 48), P(128, 68), P(80, 64), close: true, fill: brown, stroke: thin)
  draw.line(P(86, 46), P(112, 40), P(120, 52), P(100, 58), close: true, fill: rgb("#d0a070"), stroke: thin)
  draw.line(P(220, 42), P(270, 38), P(290, 54), P(270, 74), P(228, 66), close: true, fill: brown, stroke: thin)
  draw.line(P(236, 48), P(264, 44), P(274, 58), P(250, 62), close: true, fill: rgb("#d0a070"), stroke: thin)
  // 中部一排三个小圆灶
  for (x, y) in ((80, 140), (112, 150), (146, 140)) {
    draw.circle(P(x, y), radius: 16 * u, fill: brown, stroke: thin)
    draw.circle(P(x, y), radius: 8 * u, fill: rgb("#e2c09a"), stroke: thin)
  }
  // 右下大设施
  draw.line(P(210, 150), P(270, 140), P(300, 170), P(290, 210), P(230, 220), P(200, 190), close: true, fill: brown, stroke: thin)
  draw.line(P(226, 160), P(262, 154), P(280, 176), P(266, 200), P(234, 202), close: true, fill: rgb("#e2c09a"), stroke: thin)
  // 中下设施
  draw.line(P(150, 230), P(190, 222), P(210, 250), P(190, 286), P(150, 280), close: true, fill: brown, stroke: thin)
  draw.line(P(164, 240), P(184, 236), P(194, 256), P(178, 270), close: true, fill: rgb("#e2c09a"), stroke: thin)
  // 左下
  draw.line(P(60, 170), P(90, 164), P(104, 190), P(88, 214), P(58, 208), close: true, fill: brown, stroke: thin)

  // 编号
  for (x, y, s) in ((60, 24, "S401/1"), (125, 20, "S401/2"), (225, 26, "S402"), (300, 36, "S403"), (330, 80, "S404"), (60, 90, "S405"), (150, 100, "S406"), (210, 120, "S407"), (315, 140, "S408"), (70, 240, "S409"), (140, 270, "S410"), (280, 290, "S411"), (200, 340, "S412")) {
    tag(x, y, s, w: 18)
  }
  lab(180, 180, "第 III 期", sz: 6.6pt)
  lab(180, 194, "第 IV 期", sz: 6.6pt)
  // 注释引线
  draw.line(P(180, 164), P(160, 150), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(180, 200), P(200, 214), stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(182, 366), text(size: 5.4pt)[Pyrotechnological Installation (第 III/IV 期)], anchor: "center")

  // 比例尺
  draw.line(P(280, 360), P(340, 360), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(0, 4) { draw.line(P(280 + i * 20, 355), P(280 + i * 20, 365), stroke: thin) }
  draw.content(P(280, 372), text(size: 5.2pt)[0], anchor: "center")
  draw.content(P(340, 372), text(size: 5.2pt)[2 m], anchor: "center")
})