// =====================================================================
// 图 10.1 —— 六大地区人均 GDP 对数（1700–2000 年，1990 年国际元）
// 原图：pipeline_typst/macro/figures/fig10_1.png（1334×720 px）
// 六条曲线按原图像素逐点量取（每 24 px 取一点，保持历史长时段走势）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 六地区配色
#let c-red = rgb(229, 30, 37)
#let c-gray = rgb(87, 88, 90)
#let c-yellow = rgb(247, 191, 19)
#let c-green = rgb(39, 179, 75)
#let c-blue = rgb(66, 149, 209)
#let c-purple = rgb(77, 41, 120)

// 各区域量取点（原图像素坐标）
#let africa = ((391,464),(487,467),(535,468),(583,469),(631,470),(679,471),(727,472),(775,474),(823,474),(871,476),(919,474),(967,473),(991,468),(1003,454),(1015,436),(1027,404),(1039,360))
#let east-eur = ((739,477),(775,472),(811,468),(847,463),(883,459),(919,448),(943,441),(967,434),(979,430),(991,402),(1003,395),(1015,345),(1027,327),(1039,236))
#let west-eur = ((391,443),(427,446),(463,450),(499,453),(535,456),(571,460),(607,463),(643,466),(679,470),(715,472),(727,469),(751,460),(787,448),(823,435),(859,422),(895,410),(931,397),(967,384),(979,378),(1003,320),(1015,279),(1027,246),(1039,148))
#let asia = ((391,466),(463,466),(523,465),(583,465),(655,465),(715,465),(727,464),(751,461),(787,456),(823,452),(859,448),(895,446),(931,446),(979,446),(1003,448),(1015,428),(1027,421),(1039,316))
#let lat-am = ((775,477),(847,477),(883,476),(907,472),(931,461),(955,448),(979,432),(991,430),(1003,422),(1015,363),(1027,312),(1039,242))
#let offshoots = ((391,478),(523,478),(655,478),(787,478),(895,479),(919,476),(943,464),(955,442),(967,417),(979,391),(991,352),(1003,300),(1015,240),(1027,199),(1039,124))

#let draw-series(pts, col) = draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1pt + col)

#context canvas({
  draw.rect(P(0, 0), P(1334, 720), fill: white, stroke: none)

  // 水平网格线（11 到 6）
  for y in (112, 203, 294, 386, 478) {
    draw.line(P(350, y), P(1055, y), stroke: 0.4pt + rgb(180, 180, 180))
  }
  draw.line(P(350, 20), P(350, 499), stroke: 0.7pt)
  draw.line(P(350, 499), P(1055, 499), stroke: 0.7pt)

  // y 轴刻度
  for (i, lab) in ([11], [10], [9], [8], [7], [6]).enumerate() {
    let y = 20 + i * 91.6
    draw.line(P(350, y), P(342, y), stroke: 0.7pt)
    draw.content(P(333, y), text(size: 10pt)[#lab], anchor: "east")
  }
  draw.content(P(238, 255), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[人均 GDP 对数（1990 年国际元）]), anchor: "center")

  // x 轴刻度（0–2000 年）
  for (i, lab) in ([0], [250], [500], [750], [1000], [1250], [1500], [1750], [2000]).enumerate() {
    let x = 378 + i * 83.25
    draw.line(P(x, 499), P(x, 508), stroke: 0.7pt)
    draw.content(P(x, 518), text(size: 10pt)[#lab], anchor: "north")
  }
  draw.content(P(640, 582), text(size: 11pt, weight: "bold")[年份], anchor: "center")

  // 六条曲线
  draw-series(africa, c-red)
  draw-series(east-eur, c-gray)
  draw-series(west-eur, c-yellow)
  draw-series(asia, c-green)
  draw-series(lat-am, c-blue)
  draw-series(offshoots, c-purple)

  // 图例（两行三列）
  let item(x, y, col, name) = {
    draw.line(P(x, y), P(x + 28, y), stroke: 1pt + col)
    draw.content(P(x + 38, y), text(size: 10pt)[#name], anchor: "west")
  }
  item(360, 630, c-red, [非洲])
  item(550, 630, c-gray, [东欧])
  item(840, 630, c-yellow, [西欧])
  item(360, 675, c-green, [亚洲])
  item(550, 675, c-blue, [拉丁美洲])
  item(840, 675, c-purple, [西方衍生地区])
})
