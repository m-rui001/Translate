// =====================================================================
// 图 19.3 —— 货币增长 ṁ 的U形动态与鞍点 m*
// 原图：pipeline_typst/macro/figures/fig19_3.png（1334×620 px）
// 红色实线自 A 出发，虚线自 B 出发，均向 m* 收敛。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 620 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)

#let solid = ((461,414),(480,435),(505,457),(525,462),(550,459),(575,451),(600,441),(625,430),(650,422),(675,415),(692,408),(715,394),(740,367),(770,330),(795,297),(812,272))
#let dashed = ((461,480),(490,488),(520,491),(550,490),(580,484),(610,472),(640,454),(670,433),(700,408),(718,380))

// 水平小箭头
#let h-arrow(x, y, dir) = {
  draw.line(P(x - dir * 8, y), P(x + dir * 8, y), stroke: 0.8pt)
  draw.line(P(x + dir * 8, y - 4), P(x + dir * 13, y), P(x + dir * 8, y + 4), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 620), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(460, 702), P(460, 30), stroke: 0.7pt)
  draw.line(P(454, 42), P(460, 28), P(466, 42), close: true, fill: black, stroke: none)
  draw.line(P(460, 414), P(930, 414), stroke: 0.7pt)
  draw.line(P(918, 409), P(931, 414), P(918, 419), close: true, fill: black, stroke: none)
  draw.content(P(442, 45), text(size: 12pt)[#text(style: "italic")[ṁ]], anchor: "center")
  draw.content(P(925, 440), text(size: 12pt, style: "italic")[m], anchor: "center")

  // 两条轨迹
  draw.hobby(..solid.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.hobby(..dashed.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red, dash: (4pt, 3pt))

  // 沿实线的方向箭头
  h-arrow(600, 441, -1)
  h-arrow(556, 458, -1)
  h-arrow(640, 427, 1)
  h-arrow(676, 411, 1)

  // A、B 与 m*
  draw.content(P(445, 414), text(size: 12pt, style: "italic")[A], anchor: "east")
  draw.content(P(445, 482), text(size: 12pt, style: "italic")[B], anchor: "east")
  draw.circle(P(692, 414), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(690, 440), text(size: 12pt)[#text(style: "italic")[m]#super[#text("*")]], anchor: "center")
})
