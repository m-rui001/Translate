// =====================================================================
// 图 1.1 —— 汽车召回与销售示意（美国与德国）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-01.png（919×433 px）
// 画面：左侧美国地图轮廓，右侧德国地图轮廓；两图之间与图内以黑色粗箭头
// 标出销量/召回量（17 m/a、64 m、3 m/a、1.5 m/a）并配有汽车小图标。
// 地图与汽车均为简化矢量示意，保留全部文字、数字与箭头方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 919
#set page(width: 14cm, height: 433 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 简化小汽车（左上角 (x,y) 为车头左上，s 为缩放倍率）
#let car(x, y, s: 1) = {
  let p = (dx, dy) => P(x + dx * s, y + dy * s)
  // 车身
  draw.line(p(5, 28), p(18, 10), p(62, 5), p(86, 12), p(96, 28), p(94, 40),
             p(4, 40), close: true, fill: rgb("#f2f2f2"), stroke: 1.1pt + ink)
  // 车窗
  draw.line(p(28, 12), p(44, 13), p(40, 25), p(20, 26), close: true,
             fill: white, stroke: 0.8pt + ink)
  draw.line(p(47, 13), p(68, 12), p(76, 25), p(44, 25), close: true,
             fill: white, stroke: 0.8pt + ink)
  // 车轮
  draw.circle(p(24, 40), radius: 8 * s * u, fill: white, stroke: 1.2pt + ink)
  draw.circle(p(74, 40), radius: 8 * s * u, fill: white, stroke: 1.2pt + ink)
  draw.circle(p(24, 40), radius: 3 * s * u, fill: ink, stroke: none)
  draw.circle(p(74, 40), radius: 3 * s * u, fill: ink, stroke: none)
  // 车灯
  draw.line(p(88, 24), p(94, 26), stroke: 1.0pt + ink)
}

// 黑色粗箭头：水平，从 x0 到 x1（y 固定）
#let thick-arrow(x0, x1, y) = {
  let dir = if x1 > x0 { 1 } else { -1 }
  let xb = x1 - dir * 34
  draw.rect(P(calc.min(x0, xb), y - 9), P(calc.max(x0, xb), y + 9), fill: ink, stroke: none)
  draw.line(P(x1, y), P(xb, y - 16), P(xb, y + 16), close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(919, 433), fill: white, stroke: none)

  // --- 美国地图轮廓（简化折线） ---
  let us = (
    (18, 65), (45, 55), (80, 58), (130, 68), (200, 62), (270, 72), (320, 62),
    (355, 40), (390, 48), (404, 80), (430, 110), (438, 150), (455, 175),
    (450, 215), (430, 245), (438, 295), (455, 330), (440, 380), (420, 405),
    (400, 385), (370, 365), (300, 350), (230, 360), (170, 365), (120, 350),
    (80, 300), (25, 260), (15, 200), (25, 140), (15, 95), (18, 65),
  )
  draw.line(..us.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + ink)

  // --- 德国地图轮廓（简化折线） ---
  let de = (
    (742, 195), (770, 185), (800, 190), (820, 180), (845, 200), (855, 235),
    (880, 255), (888, 290), (875, 320), (885, 355), (860, 380), (830, 395),
    (800, 390), (775, 405), (750, 390), (730, 360), (735, 330), (720, 305),
    (728, 275), (715, 250), (730, 220), (742, 195),
  )
  draw.line(..de.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + ink)

  // --- 汽车图标 ---
  car(45, 95, s: 0.8)       // 美国左上角一辆
  for i in range(4) {        // 美国底部四辆召回汽车
    car(35 + i * 92, 355, s: 0.9)
  }
  car(680, 85, s: 0.8)       // 德国上方两辆
  car(760, 60, s: 0.8)
  car(760, 330, s: 0.9)      // 德国下方一辆

  // --- 箭头与文字 ---
  // 美国境内：年销量箭头（向右）
  thick-arrow(112, 250, 152)
  draw.content(P(355, 130), text(size: 10.5pt, style: "italic")[年销量 1700 万辆], anchor: "center")
  // 美国境内：召回箭头（向左）
  thick-arrow(280, 70, 262)
  draw.content(P(310, 235), text(size: 10.5pt, style: "italic")[2014 年召回 6400 万辆], anchor: "center")
  // 美德之间：3 m/a 向右
  draw.content(P(655, 218), text(size: 10.5pt)[3 m/a], anchor: "center")
  thick-arrow(690, 795, 218)
  // 美德之间：1.5 m/a 向左
  draw.content(P(655, 318), text(size: 10.5pt)[1.5 m/a], anchor: "center")
  thick-arrow(790, 700, 318)
})
