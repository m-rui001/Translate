// =====================================================================
// 图 7.28 —— 17 个区段的平均响应时间；拟合到区段 2–15 的指数回归线
// 原图：figures/7.28.png（748×740 px）
// 横轴：片段（240 次试验）；纵轴：响应时间（毫秒，440–540）。
// 青色“+”为数据点；红线为 Response_time ∝ exp(-0.026 Segment) 拟合线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 748
#set page(width: W*1cm, height: 740 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let R = rgb("#FF0000")
#let C = rgb("#00FFFF")
#let d-cyan = ((160,38), (194,278), (263,364), (229,378), (298,390), (332,406), (366,460), (400,496), (675,506), (469,542), (504,560), (538,562), (710,564), (640,617))

#context canvas({
  draw.rect(P(0, 0), P(748, 740), fill: white, stroke: none)
  draw.line(P(139, 15), P(139, 644), stroke: 1.1pt + K)
  draw.line(P(139, 644), P(725, 644), stroke: 1.1pt + K)
  for (x, t) in ((139, "1"), (297.5, "5"), (469, "10"), (641, "15")) {
    draw.line(P(x, 644), P(x, 651), stroke: 1pt + K)
    draw.content(P(x, 678), [#t], anchor: "center")
  }
  for (y, t) in ((68, "540"), (176.5, "520"), (285, "500"), (393.5, "480"), (502, "460"), (610.5, "440")) {
    draw.line(P(132, y), P(139, y), stroke: 1pt + K)
    draw.content(P(126, y), [#t], anchor: "east")
  }
  draw.content(P(432, 710), [片段（240 次试验）], anchor: "center")
  draw.content(P(44, 330), text(rotate(-90deg, reflow: true)[响应时间（毫秒）]), anchor: "center")
  // 拟合线
  draw.line(P(196, 315), P(644, 646), stroke: 1.3pt + R)
  // 数据点
  for (x, y) in d-cyan {
    draw.line(P(x - 8, y), P(x + 8, y), stroke: 1.1pt + C)
    draw.line(P(x, y - 8), P(x, y + 8), stroke: 1.1pt + C)
  }
})
