// =====================================================================
// 图 5.7 —— 增材制造中的支撑结构与去除/变形示意
// 原图：figures/fig5.7.jpg（677×627）。上：深灰色成形平台，摆放竖直、
// 倾斜、水平三个带支撑的零件（红点为原点标记）；中：水平梁下密集
// 支撑齿，红色高亮线标注 去除支撑；下：支撑去除后梁的弯曲
// 位移，标注 u 与 位移。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 627
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let 片 = rgb("#454545")
#let gridc = rgb("#565656")
#let part = rgb("#b8b8b8")
#let part-sh = rgb("#8e8e8e")
#let supportc = rgb("#787878")
#let red = rgb("#e03020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上：成形平台与三个零件 =================
  rect(65, 8, 612, 404, fill: 片, stroke: st(rgb("#2a2a2a"), 1.0pt))
  // 平台网格
  for k in range(1, 10) {
    ln((65 + k * 54.7, 8), (65 + k * 54.7, 404), stroke: st(gridc, 0.4pt))
  }
  for k in range(1, 9) {
    ln((65, 8 + k * 44), (612, 8 + k * 44), stroke: st(gridc, 0.4pt))
  }

  // --- 竖直零件（左）---
  rect(112, 50, 165, 265, fill: part, stroke: st(part-sh, 0.8pt))
  rect(112, 50, 165, 64, fill: rgb("#d0d0d0"), stroke: none)
  rect(112, 250, 165, 265, fill: part-sh, stroke: none)

  // --- 倾斜零件（中，带下侧支撑齿）---
  // 倾斜主体：从 (245,262) 到 (445,128)
  pl(((245, 262), (428, 124), (446, 142), (300, 276), (266, 296)), close: true, fill: part, stroke: st(part-sh, 0.8pt))
  // 顶面（亮）
  pl(((245, 262), (428, 124), (444, 138), (262, 276)), close: true, fill: rgb("#cfcfcf"), stroke: none)
  // 下缘支撑齿
  for k in range(14) {
    let t = (k + 1) / 15
    let x = 272 + t * 168
    let y = 278 - t * 134
    ln((x, y), (x + 2, y + 13), stroke: st(supportc, 1.6pt))
  }

  // --- 水平零件（右，带下方支撑齿）---
  rect(290, 336, 570, 360, fill: rgb("#cfcfcf"), stroke: st(part-sh, 0.8pt))
  // 顶面
  pl(((290, 336), (304, 326), (584, 326), (570, 336)), close: true, fill: rgb("#dedede"), stroke: st(part-sh, 0.6pt))
  // 端部
  rect(570, 336, 584, 380, fill: part, stroke: st(part-sh, 0.8pt))
  // 支撑齿
  for k in range(24) {
    let x = 304 + k * 11
    ln((x, 362), (x, 382), stroke: st(supportc, 1.8pt))
  }

  // 平台原点红点
  circle(198, 345, 5, fill: red, stroke: none)

  // ================= 中：梁下支撑与 去除支撑 =================
  // 左侧基座与平台
  rect(0, 452, 110, 510, fill: rgb("#707070"), stroke: none)
  rect(0, 452, 540, 486, fill: rgb("#8a8a8a"), stroke: st(rgb("#5a5a5a"), 0.6pt))
  // 支撑齿（垂直细柱）
  for k in range(28) {
    let x = 80 + k * 16.2
    rect(x, 472, x + 8, 506, fill: rgb("#7a7a7a"), stroke: none)
  }
  // 右侧阶梯端块
  pl(((520, 472), (546, 472), (546, 506), (520, 506)), close: true, fill: rgb("#7a7a7a"), stroke: none)
  // 红色高亮线（待去除的支撑层界面）
  ln((78, 464), (590, 464), stroke: st(red, 3.2pt))
  // 文字
  txt(560, 494, [去除支撑], size: 11pt, fill: rgb("#222222"), anchor: "west")

  // ================= 下：去除支撑后的弯曲变形 =================
  // 左侧基座
  pl(((0, 540), (78, 540), (78, 600), (0, 600)), close: true, fill: rgb("#707070"), stroke: none)
  // 弯曲梁（下凹曲线）
  let beam = ()
  for i in range(31) {
    let t = i / 30
    let x = 78 + t * 462
    let y = 566 - 16 * t + 6 * t * t
    beam.push((x, y))
  }
  // 梁体填充：上缘与下缘
  let upper = beam.map(q => (q.at(0), q.at(1)))
  let lower = ()
  for j in range(31) {
    let q = beam.at(30 - j)
    lower.push((q.at(0), q.at(1) + 9))
  }
  draw.line(..(upper + lower).map(q => P(q.at(0), q.at(1))), close: true, fill: rgb("#7e7e7e"), stroke: st(rgb("#5a5a5a"), 0.6pt))
  // 底部暗色固定座
  pl(((78, 583), (540, 566), (540, 594), (78, 594)), close: true, fill: rgb("#3c3c3c"), stroke: none)

  // 位移标注：双向箭头 u
  ln((560, 528), (560, 566), stroke: st(rgb("#222222"), 1.2pt))
  pl(((560, 524), (555, 532), (565, 532)), close: true, fill: rgb("#222222"), stroke: none)
  pl(((560, 570), (555, 562), (565, 562)), close: true, fill: rgb("#222222"), stroke: none)
  txt(576, 544, [$u$], size: 12pt, fill: rgb("#222222"), anchor: "west")
  txt(556, 584, [位移], size: 11pt, fill: rgb("#222222"), anchor: "west")
})
