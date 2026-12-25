// ============================================================
// 图 16.x RStudio “Create New Project” 对话框：目录名与位置
// 原图：ch16_ch16-0019_0_rproj4_col.png（1040×732 px）
// R 标志、Directory name 输入框（Meta-Analysis Project）、子目录输入框、
// Browse...、Open in new session 复选框与 Create Project / Cancel 按钮。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st

#let W = 1040
#let H = 732
#let k = kit(W, H, wcm: 13.0)
#let rect = k.rect
#let txt = k.txt
#let pl = k.pl
#let P = k.P
#let t(x, y, body, size: 5pt, fill: rgb("#222222"), anchor: "west", weight: "regular") = txt(x, y, body, size: size, fill: fill, anchor: anchor, weight: weight)

#set page(width: 13.0cm, height: 13.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")
#set smartquote(enabled: false)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  rect(0, 0, W, 52, fill: rgb("#dedede"), stroke: st(rgb("#c0c0c0"), 1pt))
  t(24, 27, [New Project], size: 5.4pt, weight: "bold")
  // Back 按钮
  draw.line(P(28, 120), P(56, 150), P(28, 180), P(172, 180), P(172, 120),
    fill: rgb("#e4e4e4"), stroke: st(rgb("#b0b0b0"), 1.2pt), close: true)
  t(80, 150, [Back], size: 6pt, weight: "bold", anchor: "center")
  t(260, 154, [Create New Project], size: 8.2pt, weight: "bold")

  // 左侧 R 立方体标志
  draw.line(P(60, 260), P(230, 260), P(352, 330), P(352, 470), P(190, 540), P(60, 460),
    fill: rgb("#cfe4f4"), stroke: st(rgb("#6a9ac0"), 1.5pt), close: true)
  draw.line(P(230, 260), P(230, 360), P(352, 330), stroke: st(rgb("#6a9ac0"), 1.2pt))
  draw.line(P(230, 360), P(60, 440), stroke: st(rgb("#6a9ac0"), 1.2pt))
  txt(160, 410, [R], size: 46pt, fill: rgb("#2a5fa0"), weight: "bold")
  // 倒影
  draw.line(P(78, 540), P(200, 580), P(330, 530), stroke: st(rgb("#9ac0dc"), 6pt))

  // 目录名
  t(268, 326, [Directory name:], size: 6pt, weight: "bold")
  rect(268, 344, 845, 402, fill: white, stroke: st(rgb("#4d90d0"), 2.2pt), radius: 3pt)
  t(282, 372, [Meta-Analysis Project], size: 7pt)
  // 光标
  rect(540, 356, 544, 392, fill: rgb("#222222"), stroke: none)
  // 子目录
  t(268, 432, [Create project as subdirectory of:], size: 6pt, weight: "bold")
  rect(268, 446, 850, 494, fill: white, stroke: st(rgb("#a8a8a8"), 1.4pt), radius: 3pt)
  t(282, 470, [~/Documents/R], size: 7pt)
  rect(864, 438, 1004, 492, fill: rgb("#ededed"), stroke: st(rgb("#9a9a9a"), 1.2pt), radius: 4pt)
  t(902, 465, [Browse...], size: 6.4pt)

  // 底部控件
  rect(26, 662, 48, 684, fill: white, stroke: st(rgb("#888888"), 1.2pt))
  t(58, 673, [Open in new session], size: 6pt)
  rect(668, 672, 856, 718, fill: rgb("#f0f0f0"), stroke: st(rgb("#9a9a9a"), 1.2pt), radius: 6pt)
  t(762, 695, [Create Project], size: 7pt, anchor: "center", weight: "bold")
  rect(884, 672, 1004, 718, fill: rgb("#f0f0f0"), stroke: st(rgb("#9a9a9a"), 1.2pt), radius: 6pt)
  t(944, 695, [Cancel], size: 6.4pt, anchor: "center")
})
