// ============================================================
// 图 15.x robvis 网站“Weighted Summary Plot”设置页截图
// 原图：ch15_ch15-0161_0_robvis-app-summary-plot.png（843×823 px）
// 深色导航栏 + Set-up / Options（权重与总体偏倚复选框）/ Download 表单。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 843
#let H = 823
#let k = kit(W, H, wcm: 10.0)
#let rect = k.rect
#let txt = k.txt
#let ln = k.ln
#let pl = k.pl
#let P = k.P

#let t(x, y, body, size: 5pt, fill: rgb("#333333"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)
#let bcol = rgb("#bdbdbd")
#let sel(y, label) = {
  rect(25, y, 315, y + 26, fill: white, stroke: st(bcol, 1.0pt), radius: 3pt)
  t(35, y + 13, label, size: 5.6pt, fill: rgb("#555555"))
  draw.line(P(288, y + 9), P(295, y + 16), P(302, y + 9), stroke: st(rgb("#333333"), 1.3pt))
}

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 导航栏
  rect(0, 0, W, 30, fill: rgb("#262626"), stroke: none)
  t(6, 15, [robvis], size: 6.4pt, fill: white)
  rect(70, 0, 120, 30, fill: rgb("#1a1a1a"), stroke: none)
  t(80, 15, [Home], size: 4.4pt, fill: white)
  t(138, 15, [Traffic Light Plot], size: 4.4pt, fill: white)
  t(240, 15, [Weighted Summary Plot], size: 4.4pt, fill: white)
  t(378, 15, [About], size: 4.4pt, fill: white)
  t(422, 15, [FAQs], size: 4.4pt, fill: white)

  // 标题
  t(14, 95, [Weighted barplot visualisation of risk-of-bias assessments], size: 9.4pt, fill: rgb("#555555"))

  // 面板
  rect(13, 124, 336, 823, fill: rgb("#f7f7f7"), stroke: st(rgb("#dddddd"), 1.2pt))
  // Set-up
  t(32, 163, [Set-up], size: 8pt, fill: rgb("#222222"), weight: "bold")
  t(32, 196, [Choose CSV file:], size: 4.5pt)
  rect(32, 207, 104, 242, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  t(46, 225, [Browse...], size: 5pt, fill: rgb("#444444"))
  rect(104, 207, 315, 242, fill: rgb("#f2f2f2"), stroke: st(bcol, 1.0pt))
  t(116, 225, [No file selected], size: 5pt, fill: rgb("#777777"))
  t(32, 304, [Specify assessment tool used:], size: 4.5pt)
  sel(315, [Choose])
  rect(25, 365, 90, 403, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  t(46, 384, [Reset], size: 5pt, fill: rgb("#444444"))
  ln((25, 429), (315, 429), stroke: st(rgb("#dddddd"), 1.0pt))

  // Options
  t(25, 458, [Options], size: 8pt, fill: rgb("#222222"), weight: "bold")
  // 复选框 1（已勾选）
  rect(25, 475, 37, 487, fill: rgb("#e4e4e4"), stroke: st(rgb("#999999"), 1.0pt))
  pl(((28, 481), (32, 485), (37, 477)), stroke: st(rgb("#222222"), 1.4pt))
  t(44, 481, [Use weights (strongly recommended)?], size: 4.5pt)
  // 复选框 2（未勾选）
  rect(25, 513, 37, 525, fill: rgb("#f0f0f0"), stroke: st(rgb("#999999"), 1.0pt))
  t(46, 519, [Include overall risk of bias?], size: 4.5pt)
  t(25, 557, [Choose colour scheme:], size: 4.5pt)
  sel(568, [Cochrane colours])
  ln((25, 623), (315, 623), stroke: st(rgb("#dddddd"), 1.0pt))

  // Download
  t(25, 656, [Download], size: 8pt, fill: rgb("#222222"), weight: "bold")
  t(25, 687, [Specify download format:], size: 4.5pt)
  sel(698, [Choose])
  rect(28, 754, 170, 798, fill: rgb("#e4e4e4"), stroke: st(bcol, 1.0pt), radius: 2pt)
  let ix = 48
  let iy = 776
  ln((ix, iy - 9), (ix, iy + 2), stroke: st(rgb("#333333"), 1.5pt))
  pl(((ix - 5, iy - 3), (ix, iy + 3), (ix + 5, iy - 3)), stroke: st(rgb("#333333"), 1.5pt))
  ln((ix - 8, iy + 8), (ix + 8, iy + 8), stroke: st(rgb("#333333"), 1.5pt))
  t(60, 776, [Download plot], size: 5pt, fill: rgb("#333333"))
})
