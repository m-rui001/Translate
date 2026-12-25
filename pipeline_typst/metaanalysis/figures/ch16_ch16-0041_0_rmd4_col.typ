// ============================================================
// 图 16.x RStudio 工具栏 Knit 下拉菜单
// 原图：ch16_ch16-0041_0_rmd4_col.png（795×768 px）
// 放大工具栏（打开/保存/拼写/搜索/Knit）与 Knit 菜单项：
// Knit to HTML/PDF/Word、Knit with Parameters...、Knit Directory、Clear Knitr Cache...
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 795
#let H = 768
#let k = kit(W, H, wcm: 9.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 8pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 9.0cm, height: 9.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 工具栏
  rect(0, 0, W, 122, fill: rgb("#f4f4f4"), stroke: none)
  pl(((0, 122), (W, 122)), stroke: st(rgb("#c8c8c8"), 2pt))
  // 竖分隔
  for x in (106, 190, 262, 508) { draw.line(P(x, 24), P(x, 104), stroke: st(rgb("#c8c8c8"), 2.5pt)) }
  // 打开文件夹图标
  draw.line(P(42, 54), P(84, 54), P(78, 92), P(36, 92), fill: rgb("#b8d4ec"), stroke: st(rgb("#5a7a9a"), 2.5pt), close: true)
  draw.line(P(42, 54), P(60, 34), P(78, 54), stroke: st(rgb("#5a7a9a"), 2pt))
  // 保存图标
  rect(122, 34, 172, 96, fill: rgb("#6a9ac8"), stroke: st(rgb("#3a6a98"), 2.5pt), radius: 2pt)
  rect(134, 34, 160, 56, fill: rgb("#f4f4f4"), stroke: st(rgb("#3a6a98"), 2pt))
  rect(132, 66, 162, 92, fill: white, stroke: st(rgb("#3a6a98"), 2pt))
  // ABC 拼写图标
  txt(206, 54, [ABC], size: 9pt, fill: rgb("#999999"), weight: "bold")
  draw.line(P(214, 84), P(228, 72), P(256, 86), stroke: st(rgb("#4a9a3a"), 3.5pt))
  // 放大镜
  draw.circle(P(304, 58), radius: 18 * k.u, fill: rgb("#b8d4ec"), stroke: st(rgb("#5a7a9a"), 2.5pt))
  draw.line(P(318, 74), P(340, 94), stroke: st(rgb("#5a7a9a"), 4pt))
  // 毛线球 + Knit
  draw.circle(P(382, 60), radius: 24 * k.u, fill: rgb("#3a5fa0"), stroke: none)
  draw.arc(P(382, 60), start: 20deg, stop: 300deg, radius: 16 * k.u, stroke: st(rgb("#8ab0e0"), 2pt))
  draw.arc(P(382, 64), start: 160deg, stop: 380deg, radius: 14 * k.u, stroke: st(rgb("#8ab0e0"), 2pt))
  txt(424, 76, [Knit], size: 17pt, fill: rgb("#222222"))
  draw.line(P(498, 60), P(512, 76), P(526, 60), stroke: st(rgb("#222222"), 4pt))

  // 菜单面板
  rect(26, 140, 760, 764, fill: rgb("#fbfbfb"), stroke: st(rgb("#8a8a8a"), 2.5pt), radius: 3pt)
  // 高亮项
  rect(34, 148, 752, 232, fill: rgb("#cfe2f5"), stroke: none)
  // 图标：地球 + 文档
  rect(52, 168, 96, 214, fill: white, stroke: st(rgb("#888888"), 2pt))
  draw.circle(P(66, 190), radius: 17 * k.u, fill: rgb("#4a8ac8"), stroke: st(rgb("#2a5a8a"), 2pt))
  draw.arc(P(66, 190), start: 0deg, stop: 360deg, radius: 10 * k.u, stroke: st(rgb("#b8d8f0"), 1.6pt))
  draw.line(P(49, 190), P(83, 190), stroke: st(rgb("#b8d8f0"), 1.6pt))
  t(116, 192, [Knit to HTML], size: 12.5pt)
  // Knit to PDF
  rect(52, 256, 96, 302, fill: white, stroke: st(rgb("#888888"), 2pt))
  rect(44, 262, 74, 274, fill: rgb("#c82a2a"), stroke: none)
  draw.line(P(60, 292), P(80, 286), P(94, 276), stroke: st(rgb("#c82a2a"), 2pt))
  t(116, 281, [Knit to PDF], size: 12.5pt)
  // Knit to Word
  rect(52, 342, 96, 388, fill: white, stroke: st(rgb("#888888"), 2pt))
  txt(62, 366, [W], size: 13pt, fill: rgb("#3a6ac8"), weight: "bold")
  t(116, 367, [Knit to Word], size: 12.5pt)
  // 分隔线
  for y in (420, 510, 616, 710) { draw.line(P(32, y), P(754, y), stroke: st(rgb("#c8c8c8"), 2pt)) }
  t(116, 468, [Knit with Parameters...], size: 12.5pt)
  t(116, 564, [Knit Directory], size: 12.5pt)
  draw.line(P(692, 548), P(712, 564), P(692, 580), fill: rgb("#222222"), stroke: none, close: true)
  t(116, 678, [Clear Knitr Cache...], size: 12.5pt)
  // 扫帚图标
  draw.line(P(78, 654), P(96, 682), stroke: st(rgb("#b08030"), 6pt))
  draw.line(P(68, 690), P(104, 672), stroke: st(rgb("#e0b040"), 8pt))
})
