// 图 2.2：不同尺度下五个自变量的碎石图
#import "../fig_common.typ": *
#let W = 1384
#let H = 667
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：x 92..1370，y 15..525；y 值 0→508，4.0→20（122 px/单位）
  draw.line(P(92, 15), P(1370, 15), P(1370, 525), P(92, 525), close: true, stroke: (paint: black, thickness: 0.7pt))
  for (v, y) in ((0, 508), (1, 386), (2, 264), (3, 142), (4, 20)) {
    draw.line(P(92, y), P(78, y), stroke: 0.6pt)
    draw.content(P(64, y), text(font: sans-font, size: 9pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  for (i, x) in ((1, 140), (2, 425), (3, 712), (4, 1000), (5, 1285)) {
    draw.line(P(x, 525), P(x, 538), stroke: 0.6pt)
    draw.content(P(x, 558), text(font: sans-font, size: 9pt, str(i)), anchor: "center", padding: 0pt)
  }
  draw.content(P(730, 620), text(font: sans-font, size: 10pt, "主成分"), anchor: "center", padding: 0pt)
  draw.content(P(32, 270), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "方差")), anchor: "center", padding: 0pt)
  // 折线：(1,4.05) (2,0.42) (3,0.30) (4,0.19) (5,0.12)
  let pts = ((140, 14), (425, 457), (712, 472), (1000, 485), (1285, 494))
  poly(P, pts, color: black, w: 0.8pt)
})
