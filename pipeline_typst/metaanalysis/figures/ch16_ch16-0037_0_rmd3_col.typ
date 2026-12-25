// ============================================================
// 图 16.x RStudio 工具栏 Insert 按钮与下拉菜单（R / Bash）
// 原图：ch16_ch16-0037_0_rmd3_col.png（560×390 px）
// 局部放大：绿色 C+ 图标、Insert ▾ 与两项代码块菜单。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 560
#let H = 390
#let k = kit(W, H, wcm: 7.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P

#set page(width: 7.0cm, height: 7.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部工具栏底纹
  rect(0, 0, W, 122, fill: rgb("#f2f2f2"), stroke: none)
  pl(((0, 122), (W, 122)), stroke: st(rgb("#c8c8c8"), 2pt))
  // 绿色 C+ 图标
  rect(212, 40, 244, 86, fill: rgb("#4a9a3a"), stroke: none, radius: 6pt)
  rect(228, 34, 258, 88, fill: rgb("#4a9a3a"), stroke: none, radius: 6pt)
  txt(244, 62, [C], size: 22pt, fill: white, weight: "bold")
  draw.circle(P(232, 44), radius: 15 * k.u, fill: white, stroke: st(rgb("#4a9a3a"), 2pt))
  draw.line(P(223, 44), P(241, 44), stroke: st(rgb("#4a9a3a"), 4pt))
  draw.line(P(232, 35), P(232, 53), stroke: st(rgb("#4a9a3a"), 4pt))
  // Insert 文字与下拉三角
  txt(308, 86, [Insert], size: 22pt, fill: rgb("#222222"), weight: "bold")
  draw.line(P(468, 68), P(486, 86), P(504, 68), stroke: st(rgb("#222222"), 5pt))
  // 竖向分隔线
  draw.line(P(526, 34), P(526, 110), stroke: st(rgb("#cccccc"), 2pt))

  // 下拉菜单面板
  rect(48, 156, 540, 390, fill: rgb("#fbfbfb"), stroke: st(rgb("#9a9a9a"), 2.5pt), radius: 4pt)
  // R 项
  // 文档图标
  draw.line(P(92, 190), P(146, 190), P(168, 214), P(168, 266), P(92, 266),
    fill: white, stroke: st(rgb("#888888"), 2pt), close: true)
  draw.line(P(146, 190), P(146, 214), P(168, 214), stroke: st(rgb("#888888"), 2pt))
  draw.circle(P(108, 214), radius: 16 * k.u, fill: rgb("#3a5fa0"), stroke: none)
  txt(108, 216, [R], size: 13pt, fill: white, weight: "bold")
  txt(218, 232, [R], size: 26pt, fill: rgb("#111111"), weight: "bold")
  // 分隔线
  draw.line(P(84, 292), P(500, 292), stroke: st(rgb("#cccccc"), 2pt))
  // Bash 项
  draw.line(P(92, 314), P(146, 314), P(168, 338), P(168, 390), P(92, 390),
    fill: white, stroke: st(rgb("#888888"), 2pt), close: true)
  draw.line(P(146, 314), P(146, 338), P(168, 338), stroke: st(rgb("#888888"), 2pt))
  rect(86, 340, 132, 370, fill: rgb("#2a2a4a"), stroke: none, radius: 3pt)
  txt(109, 356, [#raw("$_")], size: 13pt, fill: white, weight: "bold")
  txt(208, 356, [Bash], size: 26pt, fill: rgb("#111111"), weight: "bold")
})
