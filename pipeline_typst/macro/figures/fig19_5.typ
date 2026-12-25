// =====================================================================
// 图 19.5 —— 预期变化后 (b, m) 相图中的均衡移动 E′ → E
// 原图：pipeline_typst/macro/figures/fig19_5.png（1334×555 px）
// 深绿 ṁ′ = 0、亮绿 ṁ = 0、红线 ḃ′ = 0、棕线 ḃ = 0 与蓝色调整路径 s。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 555 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let green = rgb(40, 170, 60)
#let dgreen = rgb(10, 110, 40)
#let brown = rgb(150, 90, 20)
#let blue = rgb(60, 120, 190)

// 沿斜线向右下的小箭头
#let diag-arrow(x, y, dx, dy) = {
  draw.line(P(x - dx * 10, y - dy * 10), P(x, y), stroke: 0.9pt)
  draw.line(P(x - 8, y - 1), P(x + 1, y), P(x - 1, y - 8), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 555), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(388, 499), P(388, 30), stroke: 0.7pt)
  draw.line(P(382, 42), P(388, 28), P(394, 42), close: true, fill: black, stroke: none)
  draw.line(P(388, 499), P(865, 499), stroke: 0.7pt)
  draw.line(P(853, 494), P(866, 499), P(853, 504), close: true, fill: black, stroke: none)
  draw.content(P(370, 35), text(size: 12pt, style: "italic")[m], anchor: "center")
  draw.content(P(860, 520), text(size: 12pt, style: "italic")[b], anchor: "center")

  // 四条零值线
  draw.line(P(388, 283), P(738, 283), stroke: 1pt + dgreen)
  draw.line(P(388, 378), P(738, 378), stroke: 1pt + green)
  draw.line(P(420, 447), P(668, 166), stroke: 1pt + red)
  draw.line(P(552, 447), P(790, 166), stroke: 1pt + brown)
  draw.content(P(762, 283), text(size: 12pt)[#text(style: "italic")[ṁ]′ = 0], anchor: "west")
  draw.content(P(762, 378), text(size: 12pt)[#text(style: "italic")[ṁ] = 0], anchor: "west")
  draw.content(P(690, 150), text(size: 12pt)[#text(style: "italic")[ḃ]′ = 0], anchor: "center")
  draw.content(P(825, 152), text(size: 12pt)[#text(style: "italic")[ḃ] = 0], anchor: "center")

  // 蓝色调整路径 s
  draw.line(P(530, 196), P(610, 378), P(682, 442), stroke: 1pt + blue)
  draw.content(P(512, 188), text(size: 12pt, style: "italic")[s], anchor: "center")
  draw.content(P(670, 470), text(size: 12pt, style: "italic")[s], anchor: "center")

  // 均衡点 E′、E
  draw.circle(P(565, 283), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(610, 378), radius: 3.6 * u, fill: black, stroke: none)

  // E 下方沿路径的调整箭头（向右下）
  diag-arrow(620, 392, 1, 1)
  diag-arrow(630, 404, 1, 1)
  diag-arrow(640, 416, 1, 1)
})
