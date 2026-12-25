// ============================================================
// 图 16.x OSF 项目操作按钮（局部放大）：Private / Make Public / Fork / 更多
// 原图：ch16_ch16-0080_0_osf5.png（768×117 px）
// 四个浅灰圆角按钮及分叉图标、计数 0、省略号。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 768
#let H = 117
#let k = kit(W, H, wcm: 10.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 8pt, fill: rgb("#444444"), anchor: "center", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  // Private
  rect(20, 14, 170, 100, fill: rgb("#fafafa"), stroke: st(rgb("#c8c8c8"), 1.4pt), radius: 5pt)
  t(95, 57, [Private], size: 13pt)
  // Make Public
  rect(190, 14, 480, 100, fill: rgb("#fafafa"), stroke: st(rgb("#c8c8c8"), 1.4pt), radius: 5pt)
  t(335, 57, [Make Public], size: 13pt)
  // Fork 按钮
  rect(500, 14, 650, 100, fill: rgb("#fafafa"), stroke: st(rgb("#c8c8c8"), 1.4pt), radius: 5pt)
  // 分叉图标
  draw.circle(P(536, 46), radius: 11 * k.u, fill: none, stroke: st(rgb("#222222"), 3pt))
  draw.circle(P(536, 92), radius: 11 * k.u, fill: none, stroke: st(rgb("#222222"), 3pt))
  draw.circle(P(560, 68), radius: 11 * k.u, fill: none, stroke: st(rgb("#222222"), 3pt))
  draw.line(P(536, 57), P(536, 81), stroke: st(rgb("#222222"), 3pt))
  draw.line(P(536, 68), P(549, 68), stroke: st(rgb("#222222"), 3pt))
  t(586, 57, [0], size: 15pt, fill: rgb("#222222"))
  // ... 按钮
  rect(670, 14, 760, 100, fill: rgb("#fafafa"), stroke: st(rgb("#c8c8c8"), 1.4pt), radius: 5pt)
  for i in range(3) { draw.circle(P(700 + i * 15, 57), radius: 5.5 * k.u, fill: rgb("#222222"), stroke: none) }
})
