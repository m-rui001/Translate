// ============================================================
// 图 16.x RStudio 菜单：Project 下拉菜单（新建/打开项目）
// 原图：ch16_ch16-0013_0_rproj1_col.png（1344×212 px）
// 顶端工具条的 & Project 下拉项与白色菜单、悬停高亮与“Create a project”提示。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1344
#let H = 212
#let k = kit(W, H, wcm: 14.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 4pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")
#set smartquote(enabled: false)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  // 顶部工具条
  rect(0, 0, W, 30, fill: rgb("#e8e8e8"), stroke: st(rgb("#c8c8c8"), 1pt))
  t(20, 15, [⊞  ⊟  ⏷  ▾  ⌕  ▢], size: 4.6pt, fill: rgb("#666666"))
  rect(1150, 3, 1330, 27, fill: white, stroke: st(rgb("#bcbcbc"), 0.8pt), radius: 2pt)
  t(1160, 15, [& Project: (None)], size: 4.2pt)
  pl(((1312, 12), (1320, 20), (1328, 12)), stroke: st(rgb("#555555"), 1pt))
  // 下拉菜单
  rect(30, 28, 342, 205, fill: white, stroke: st(rgb("#a8a8a8"), 1.2pt))
  rect(34, 58, 338, 84, fill: rgb("#e8e8e8"), stroke: none)
  // 菜单图标
  rect(42, 38, 58, 52, fill: rgb("#6aa85a"), stroke: st(rgb("#3a6a2a"), 0.8pt))
  rect(42, 88, 58, 102, fill: rgb("#6aa85a"), stroke: st(rgb("#3a6a2a"), 0.8pt))
  t(70, 46, [New Project...], size: 4.2pt, weight: "bold")
  t(70, 72, [Open Project...], size: 4.2pt, weight: "bold")
  t(70, 100, [Open Project in New Session...], size: 4.2pt)
  t(70, 128, [Close Project], size: 4.2pt, fill: rgb("#777777"))
  // 提示气泡
  rect(98, 56, 210, 82, fill: rgb("#3a3a3a"), stroke: none, radius: 2pt)
  t(106, 69, [Create a project], size: 4pt, fill: white)
})
