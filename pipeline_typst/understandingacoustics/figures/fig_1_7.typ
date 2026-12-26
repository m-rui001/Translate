// 图 1.7：复数平面上矢量 r̄ = x + jy 的实部与虚部（|r̄|cosθ 与 |r̄|sinθ）
#set page(width: 14cm, height: 10.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 900
#let H = 670
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 实轴与虚轴
  draw.line(P(78, 600), P(870, 600), stroke: 2pt + ink)
  draw.line(P(870, 600), P(852, 592), stroke: 2pt + ink)
  draw.line(P(870, 600), P(852, 608), stroke: 2pt + ink)
  draw.line(P(78, 600), P(78, 40), stroke: 2pt + ink)
  draw.line(P(78, 40), P(70, 56), stroke: 2pt + ink)
  draw.line(P(78, 40), P(86, 56), stroke: 2pt + ink)
  draw.content(P(50, 56), anchor: "center", text(size: 22pt, fill: ink)[Im])
  draw.content(P(872, 582), anchor: "west", text(size: 22pt, fill: ink)[Re])
  draw.content(P(24, 175), anchor: "center", text(size: 20pt, fill: ink)[y])
  draw.content(P(630, 636), anchor: "center", text(size: 20pt, fill: ink)[x])
  // 投影矩形辅助线
  draw.line(P(78, 175), P(630, 175), stroke: 1.6pt + ink)
  draw.line(P(630, 175), P(630, 600), stroke: 1.6pt + ink)
  // 矢量 r̄
  draw.line(P(80, 596), P(625, 178), stroke: 3pt + ink)
  draw.line(P(625, 178), P(606, 192), stroke: 3pt + ink)
  draw.line(P(625, 178), P(622, 198), stroke: 3pt + ink)
  draw.content(P(352, 380), anchor: "center", text(size: 22pt, style: "italic", fill: ink, rotate(-45deg, reflow: true)[r̄]))
  // 夹角 θ 的圆弧
  let arc = range(0, 31).map(i => {
    let a = -50deg + i * 50deg / 30
    P(80 + 175 * calc.cos(a), 596 + 175 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.8pt + ink)
  draw.line(P(80 + 175 * calc.cos(-50deg), 596 + 175 * calc.sin(-50deg)), P(206, 428), stroke: 1.8pt + ink)
  draw.line(P(80 + 175 * calc.cos(-50deg), 596 + 175 * calc.sin(-50deg)), P(188, 452), stroke: 1.8pt + ink)
  draw.content(P(225, 498), anchor: "center", text(size: 22pt, fill: ink)[θ])

  // 顶部 |r̄|cos(θ) 标注（水平花括号）
  draw.line(P(80, 108), P(628, 108), stroke: 1.6pt + ink)
  draw.line(P(80, 108), P(80, 128), stroke: 1.6pt + ink)
  draw.line(P(628, 108), P(628, 128), stroke: 1.6pt + ink)
  draw.line(P(80, 108), P(96, 100), stroke: 1.4pt + ink)
  draw.line(P(80, 108), P(96, 116), stroke: 1.4pt + ink)
  draw.line(P(628, 108), P(612, 100), stroke: 1.4pt + ink)
  draw.line(P(628, 108), P(612, 116), stroke: 1.4pt + ink)
  draw.content(P(354, 72), anchor: "center", text(size: 22pt, fill: ink)[$|overline(r)| cos(theta)$])

  // 右侧 |r̄|sin(θ) 标注（竖直花括号）
  draw.line(P(698, 178), P(698, 598), stroke: 1.6pt + ink)
  draw.line(P(698, 178), P(718, 178), stroke: 1.6pt + ink)
  draw.line(P(698, 598), P(718, 598), stroke: 1.6pt + ink)
  draw.line(P(698, 178), P(690, 194), stroke: 1.4pt + ink)
  draw.line(P(698, 178), P(706, 194), stroke: 1.4pt + ink)
  draw.line(P(698, 598), P(690, 582), stroke: 1.4pt + ink)
  draw.line(P(698, 598), P(706, 582), stroke: 1.4pt + ink)
  draw.content(P(752, 388), anchor: "west", text(size: 22pt, fill: ink)[$|overline(r)| sin(theta)$])

  // 复数表达式
  draw.content(P(646, 142), anchor: "west", text(size: 22pt, fill: ink)[$z = x + j y$])
})
