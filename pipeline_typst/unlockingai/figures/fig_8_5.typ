// =====================================================================
// 图 8.5  足球场上的球员/球轨迹（Team 1 蓝、Team 2 绿、球红）
// 原图：fig_8_5.png（830×526 px）。含球场线、圆点（当前位置）、
// 轨迹折线与底部图例。轨迹为按原图量取的近似折线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 830
#let H = 526
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#2b5fd9")
#let green = rgb("#2e8b57")
#let red = rgb("#e23b2e")

#canvas({
  draw.rect(P(0, 0), P(830, 526), fill: white, stroke: none)
  // 球场外框
  draw.rect(P(78, 30), P(758, 478), fill: none, stroke: 1.2pt + black)
  // 中线与中圈
  draw.line(P(400, 30), P(400, 478), stroke: 1.0pt + black)
  draw.circle(P(400, 256), radius: 46 * u, fill: none, stroke: 1.0pt + black)
  draw.circle(P(400, 256), radius: 2.4 * u, fill: black, stroke: none)
  // 左右禁区与小禁区
  draw.rect(P(78, 126), P(182, 386), fill: none, stroke: 1.0pt + black)
  draw.rect(P(78, 208), P(118, 304), fill: none, stroke: 1.0pt + black)
  draw.rect(P(654, 126), P(758, 386), fill: none, stroke: 1.0pt + black)
  draw.rect(P(718, 208), P(758, 304), fill: none, stroke: 1.0pt + black)
  // 禁区弧（用折线近似）
  let arcp(cx, cy, r, a0, a1, col: black) = {
    let pts = ()
    for i in range(13) {
      let a = a0 + (a1 - a0) * i / 12
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: 1.0pt + col)
  }
  arcp(182, 256, 44, -0.9, 0.9)
  arcp(654, 256, 44, calc.pi - 0.9, calc.pi + 0.9)
  // 轨迹：Team 1 蓝线
  let line-col(pts, col, sw: 1.2pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: sw + col)
  line-col(((130, 250), (200, 306)), blue)
  line-col(((462, 220), (448, 300), (520, 380)), blue, sw: 1.5pt)
  line-col(((460, 178), (530, 150), (590, 130)), blue, sw: 1.5pt)
  line-col(((455, 200), (500, 260), (560, 230), (600, 180)), blue, sw: 1.5pt)
  line-col(((465, 290), (540, 260), (620, 210)), blue, sw: 1.5pt)
  line-col(((470, 320), (530, 340), (580, 420)), blue, sw: 1.5pt)
  line-col(((510, 260), (530, 300), (560, 250)), blue, sw: 1.5pt)
  // 轨迹：Team 2 绿线
  line-col(((500, 150), (490, 220), (540, 280), (600, 250), (650, 240)), green, sw: 1.5pt)
  line-col(((508, 180), (560, 210), (620, 200), (680, 220)), green, sw: 1.4pt)
  line-col(((470, 210), (500, 240), (550, 260)), green, sw: 1.4pt)
  line-col(((540, 160), (560, 220), (600, 280), (640, 300)), green, sw: 1.4pt)
  // 轨迹：球红线
  line-col(((620, 250), (640, 220), (600, 160), (580, 140)), red, sw: 1.6pt)
  line-col(((640, 230), (680, 260), (730, 300), (760, 310)), red, sw: 2.0pt)
  // 球员圆点 Team 1（蓝）
  for p in ((130, 250), (462, 220), (460, 178), (455, 200), (465, 290), (470, 320), (510, 260), (540, 345), (585, 262), (660, 205), (680, 340), (735, 312)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.5 * u, fill: blue, stroke: rgb("#1b3fa0"))
  }
  // 球员圆点 Team 2（绿）
  for p in ((500, 150), (508, 180), (470, 210), (540, 160), (575, 240), (600, 205), (620, 250), (640, 300), (680, 222)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.5 * u, fill: green, stroke: rgb("#1e6b41"))
  }
  // 球（红）
  draw.circle(P(760, 310), radius: 7 * u, fill: red, stroke: rgb("#b32a20"))
  // 图例
  draw.rect(P(196, 490), P(640, 522), fill: white, stroke: 0.7pt + luma(150), radius: 3pt)
  draw.line(P(214, 506), P(268, 506), stroke: 1.4pt + blue)
  draw.content(P(282, 506), text(size: 11pt)[队伍 1], anchor: "west")
  draw.line(P(370, 506), P(424, 506), stroke: 1.4pt + green)
  draw.content(P(438, 506), text(size: 11pt)[队伍 2], anchor: "west")
  draw.line(P(524, 506), P(578, 506), stroke: 1.4pt + red)
  draw.content(P(590, 506), text(size: 11pt)[球], anchor: "west")
})
