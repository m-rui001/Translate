// 图 11.3：无穷远附近叶状结构的叶及其在 R^3 中的像
#set page(width: 15cm, height: (15 * 434 / 1128) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1128
#let H = 434
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：带叶状结构的曲面与漏斗
  draw.line(P(80, 150), P(480, 55), P(640, 250), P(250, 330), close: true, fill: rgb("#f8f8f8"), stroke: 1.1pt + ink)
  let loop(cx, cy, rx, ry, col, n, amp) = {
    let pts = ()
    for k in range(0, 49) {
      let th = k / 48 * 2 * calc.pi
      let rr = 1 + amp * calc.sin(n * th + 0.6) + amp * 0.5 * calc.cos(3 * th)
      pts.push(P(cx + rx * rr * calc.cos(th), cy + ry * rr * calc.sin(th)))
    }
    draw.line(..pts, close: true, stroke: 1pt + col)
  }
  loop(360, 185, 250, 80, blue, 3, 0.035)
  loop(360, 185, 205, 66, purple, 4, 0.05)
  loop(360, 185, 155, 50, red, 6, 0.06)
  loop(360, 185, 100, 34, rgb("#e67e22"), 7, 0.05)
  // 漏斗
  draw.line(P(272, 225), P(365, 255), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(448, 225), P(365, 255), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.catmull(P(225, 205), P(255, 270), P(300, 370), P(330, 440), P(348, 465), P(368, 440), P(405, 370), P(452, 270), P(470, 225), stroke: 1.1pt + ink)
  draw.line(P(320, 360), P(340, 350), P(360, 360), P(378, 350), stroke: 0.8pt + ink)
  draw.content(P(410, 420), anchor: "west", text(size: 12pt)[compact interior])
  draw.line(P(395, 415), P(365, 445), stroke: 0.8pt + ink)
  draw.content(P(480, 55), anchor: "south-west", text(size: 13pt)[$(M^3, g, K)$])
  // 映射
  draw.catmull(P(520, 145), P(575, 120), P(640, 125), P(675, 150), stroke: 1pt + ink, mark: (end: (symbol: ">", fill: ink)))
  draw.content(P(600, 105), text(size: 11pt)[$arrow(x)$])
  draw.content(P(600, 200), text(size: 12pt)[asympt.])
  draw.content(P(600, 225), text(size: 12pt)[coordinate chart])
  // 右：R^3 像
  draw.rect(P(710, 75), P(1080, 310), stroke: 1.1pt + ink)
  loop(880, 190, 170, 72, blue, 3, 0.03)
  loop(880, 190, 130, 55, purple, 4, 0.045)
  loop(880, 190, 90, 40, red, 6, 0.06)
  loop(880, 190, 58, 27, rgb("#e67e22"), 7, 0.05)
  draw.circle(P(888, 188), radius: 24 * u, stroke: 0.8pt + blue)
  draw.circle(P(888, 188), radius: 24 * u, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  draw.circle(P(888, 188), radius: 17 * u, stroke: 0.8pt + ink)
  // 叉号（同色曲面中心）
  for (xx, yy) in ((878, 178), (898, 198)) {
    draw.line(P(xx - 7, yy - 7), P(xx + 7, yy + 7), stroke: 1.2pt + ink)
    draw.line(P(xx - 7, yy + 7), P(xx + 7, yy - 7), stroke: 1.2pt + ink)
  }
  draw.content(P(1050, 55), anchor: "south-east", text(size: 13pt)[$RR^3$])
})
