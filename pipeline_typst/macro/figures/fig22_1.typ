// =====================================================================
// 图 22.1 —— 总供给（AS）与总需求（AD1、AD2）及“通缩稳态”
// 原图：pipeline_typst/macro/figures/fig22_1.png（1334×675 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 675 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb(215, 25, 25)
#let c-green = rgb(40, 150, 60)

#let as-curve = ((433,515),(560,495),(683,472),(760,444),(830,428),(840,424),(842,300),(845,75))
#let ad1 = ((540,98),(600,148),(700,240),(760,308),(808,380),(835,408),(890,448),(800,490),(700,525),(683,542))
#let ad2 = ((538,542),(815,490),(890,448))

#context canvas({
  draw.rect(P(0, 0), P(1334, 675), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(433, 542), P(433, 50), stroke: 0.8pt)
  draw.line(P(427, 62), P(433, 48), P(439, 62), close: true, fill: black, stroke: none)
  draw.line(P(433, 542), P(965, 542), stroke: 0.8pt)
  draw.line(P(953, 537), P(966, 542), P(953, 547), close: true, fill: black, stroke: none)
  draw.content(P(410, 300), rotate(-90deg, reflow: true, text(size: 14pt, weight: "bold")[总通货膨胀率]), anchor: "center")
  draw.content(P(710, 570), text(size: 14pt, weight: "bold")[产出], anchor: "center")
  draw.content(P(772, 72), text(size: 14pt, weight: "bold")[总量], anchor: "center")
  draw.content(P(772, 96), text(size: 14pt, weight: "bold")[供给], anchor: "center")

  // AS（红色）
  draw.hobby(..as-curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-red)
  // AD1（绿色）
  draw.line(..ad1.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-green)
  // AD2（绿色）
  draw.line(..ad2.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-green)
  // 左上方的平行虚线
  draw.line(P(538, 98), P(690, 300), stroke: 0.6pt, dash: (2pt, 2pt))

  // 标注
  draw.content(P(862, 462), text(size: 14pt)[#text(style: "italic", weight: "bold")[AD]#sub[1]], anchor: "center")
  draw.content(P(705, 408), text(size: 14pt)[#text(style: "italic", weight: "bold")[AD]#sub[2]], anchor: "center")

  // Deflation Steady State
  draw.content(P(565, 362), text(size: 13pt)[通货紧缩], anchor: "center")
  draw.content(P(565, 392), text(size: 13pt)[稳态], anchor: "center")
  draw.content(P(565, 422), text(size: 13pt)[状态], anchor: "center")
  draw.line(P(598, 422), P(655, 468), stroke: 0.8pt)
  draw.line(P(646, 457), P(656, 469), P(642, 468), close: true, fill: black, stroke: none)

  // 左向箭头
  draw.line(P(742, 503), P(714, 503), stroke: 0.9pt)
  draw.line(P(722, 498), P(713, 503), P(722, 508), close: true, fill: black, stroke: none)
})
