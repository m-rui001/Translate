// 图 3.10 三种海底系泊/记录仪布放方式：(a) 单浮体释放 (b) 水面浮体悬挂 (c) 悬链线浮体
#set page(width: 14cm, height: 5.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 396
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let orange = rgb("#f08a24")
#let blue = rgb("#1f3a93")
#let brown = rgb("#7a3a24")
#let yellow = rgb("#f4e04a")
#let green = rgb("#2a9a3a")
#let purple = rgb("#5a1a7a")
#let red = rgb("#d02020")

// 向下箭头（锚/释放器）
#let darrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 2.6pt + ink)
  draw.line(..(P(x, y1 + 22), P(x - 11, y1 + 2), P(x + 11, y1 + 2)), close: true, fill: ink, stroke: none)
}
// 黄色浮球
#let buoy(x, y, r: 11) = {
  draw.circle(P(x, y), radius: r * u, fill: yellow, stroke: 1.0pt + luma(90))
}
// 紫色记录仪
#let recorder(x, y, w: 48, h: 62) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: purple, stroke: 0.8pt + luma(30))
}
// 水听器（黑色小椭圆）
#let hydro(x, y, r: 7) = {
  draw.circle(P(x, y), radius: (r * 0.8) * u, fill: luma(20), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 海面（蓝线）
  draw.line(P(10, 34), P(940, 34), stroke: 1.2pt + blue)
  draw.content(P(20, 52), anchor: "west", text(size: 8.4pt, fill: ink)[海面])
  // 左图面板编号
  draw.content(P(22, 112), anchor: "west", text(size: 12pt, fill: ink)[a)])
  // 海底（棕线）
  draw.line(P(10, 296), P(940, 296), stroke: 2.6pt + brown)

  // ===== (a) 单浮体 + 释放器 =====
  buoy(52, 224)
  draw.content(P(52, 180), anchor: "center", text(size: 8pt, fill: ink)[浮体])
  draw.line(P(52, 238), P(52, 288), stroke: 5pt + luma(40))
  draw.rect(P(45, 252), P(59, 292), fill: green, stroke: 0.6pt + luma(20))
  darrow(52, 296, 334)
  // 绳索
  draw.line(P(52, 262), P(120, 236), stroke: 1.8pt + orange)
  draw.content(P(170, 240), anchor: "center", text(size: 8.4pt, fill: ink)[绳索])
  // 声学释放（叉形）
  draw.line(P(250, 250), P(258, 288), stroke: 1.8pt + orange)
  draw.line(P(288, 250), P(280, 288), stroke: 1.8pt + orange)
  darrow(280, 296, 334)
  draw.content(P(150, 328), anchor: "west", text(size: 8.4pt, fill: ink)[海底])
  draw.content(P(305, 320), anchor: "west", text(size: 8.4pt, fill: ink)[声学释放])

  // ===== (b) 水面浮体 + GPS + 悬挂系统 =====
  draw.content(P(410, 28), anchor: "east", text(size: 12pt, fill: ink)[b)])
  // 浮体与 GPS
  buoy(630, 20, r: 9)
  draw.content(P(650, 26), anchor: "west", text(size: 8pt, fill: ink)[浮体 + GPS])
  // 悬挂系统（橙色半圆）
  draw.line(P(630, 38), P(630, 62), stroke: 1.8pt + orange)
  let semi = range(21).map(i => {
    let a = (180 + i * 9) * 1deg
    P(630 + calc.cos(a) * 20, 62 + calc.sin(a) * 26)
  })
  draw.line(..semi, close: true, fill: rgb("#e04a2a"), stroke: 0.6pt + luma(80))
  draw.content(P(560, 105), anchor: "center", text(size: 8pt, fill: ink)[悬挂])
  draw.content(P(560, 130), anchor: "center", text(size: 8pt, fill: ink)[系统])
  // 橙色缆绳到记录仪
  draw.line(P(630, 88), P(630, 176), stroke: 1.8pt + orange)
  recorder(630, 202, w: 44, h: 62)
  draw.line(P(630, 233), P(630, 268), stroke: 1.2pt + luma(30))
  hydro(630, 280, r: 7)
  draw.content(P(600, 320), anchor: "center", text(size: 8.4pt, fill: ink)[水听器])
  // 锚（橙色弧线到海底）
  draw.line(P(240, 252), P(300, 240), stroke: 1.8pt + orange)
  draw.line(P(300, 240), P(360, 224), stroke: 1.8pt + orange)
  draw.line(P(360, 224), P(420, 214), stroke: 1.8pt + orange)
  // 记录仪与锚的橙色线
  draw.line(P(360, 224), P(450, 296), stroke: 2.0pt + orange)
  draw.line(P(510, 240), P(570, 296), stroke: 2.0pt + orange)
  darrow(430, 296, 334)
  darrow(600, 296, 334)
  draw.content(P(445, 320), anchor: "center", text(size: 8.4pt, fill: ink)[锚])
  // 中图锚
  buoy(540, 232)
  draw.content(P(500, 356), anchor: "center", text(size: 8.4pt, fill: ink)[加权记录仪])
  recorder(585, 288, w: 46, h: 32)
  draw.line(P(608, 296), P(650, 300), stroke: 1.2pt + luma(30))
  hydro(660, 302, r: 6)
  draw.content(P(605, 356), anchor: "center", text(size: 8.4pt, fill: ink)[加权记录仪])

  // ===== (c) 悬链线浮体 =====
  draw.content(P(720, 20), anchor: "east", text(size: 12pt, fill: ink)[c)])
  buoy(785, 20, r: 9)
  // 橙色悬链线
  draw.line(P(785, 30), P(785, 112), stroke: 1.8pt + orange)
  draw.line(P(785, 112), P(790, 160), stroke: 1.8pt + orange)
  draw.line(P(790, 160), P(805, 190), stroke: 1.8pt + orange)
  draw.line(P(805, 190), P(825, 198), stroke: 1.8pt + orange)
  draw.line(P(825, 198), P(845, 178), stroke: 1.8pt + orange)
  // 悬链线浮体（两个黄球）
  buoy(838, 166, r: 8)
  buoy(854, 170, r: 8)
  draw.content(P(866, 158), anchor: "west", text(size: 8pt, fill: ink)[悬链线])
  draw.content(P(868, 180), anchor: "west", text(size: 8pt, fill: ink)[浮体])
  // 下降橙线到记录仪
  draw.line(P(845, 178), P(862, 214), stroke: 1.8pt + orange)
  recorder(862, 250, w: 42, h: 62)
  draw.line(P(862, 281), P(862, 312), stroke: 1.2pt + luma(30))
  hydro(862, 322, r: 7)
  // 中右图水听器与记录仪（与 b 图共用）
  draw.line(P(630, 280), P(660, 296), stroke: 1.0pt + luma(40))
})
