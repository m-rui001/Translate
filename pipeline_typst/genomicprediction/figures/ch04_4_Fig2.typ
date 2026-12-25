// 图 4.2：不同偏差与方差水平的图形表示（靶心图）
#import "../fig_common.typ": *
#let W = 898
#let H = 1010
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let target(cx, cy) = {
    draw.circle(P(cx, cy), radius: 205 * u, fill: rgb("#2f6fd0"), stroke: none)
    draw.circle(P(cx, cy), radius: 140 * u, fill: white, stroke: none)
    draw.circle(P(cx, cy), radius: 60 * u, fill: rgb("#d93a2a"), stroke: none)
  }
  let dots(cx, cy, pts) = {
    for (dx, dy) in pts { draw.circle(P(cx + dx, cy + dy), radius: 6 * u, fill: black, stroke: none) }
  }
  // 左上：低偏差低方差（集中靶心）
  target(245, 270)
  dots(245, 270, ((0, 0), (12, -8), (-14, 6), (8, 14), (-6, -16), (16, 8)))
  // 右上：低偏差高方差（围绕靶心散开）
  target(650, 270)
  dots(650, 270, ((-60, -45), (55, -30), (-35, 60), (70, 40), (-75, 25), (30, 68), (-20, -70), (85, -10), (10, -60), (-55, 65), (60, 20), (-40, -20)))
  // 左下：高偏差低方差（偏离靶心但集中）
  target(245, 760)
  dots(390, 690, ((0, 0), (12, -8), (-14, 6), (8, 14), (-6, -16), (16, 8)))
  // 右下：高偏差高方差（偏离且散开）
  target(650, 760)
  dots(745, 690, ((-40, -40), (45, -15), (-25, 55), (55, 35), (-50, 20), (25, 55), (-15, -55), (60, 0), (5, -45), (-45, 50), (45, 18), (-30, -15)))
  // 四个角标签
  for (x, y, s) in ((60, 65, "低偏差"), (440, 65, "低偏差"), (60, 560, "高偏差"), (440, 560, "高偏差")) {
    draw.content(P(x, y), text(font: sans-font, size: 12pt, s), anchor: "center", padding: 0pt)
  }
  for (x, y, s) in ((40, 265, "低方差"), (855, 265, "高方差"), (40, 755, "低方差"), (855, 755, "高方差")) {
    draw.content(P(x, y), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, s)), anchor: "center", padding: 0pt)
  }
})
