// =====================================================================
// 图 3.15 —— 不同应变下晶界附近 Δθ 分布与原子尺度位错发射
// 原图：figures/fig_3_15.png（824×700）
// (a)(b)(c) Δθ（-8°～8°）GPA 分布图，ε_z=0.025/0.03/0.04；
// (d) Σ15 与 Σ11 晶界（53°/58°）在发射位错前后的原子像（灰阶示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 824
#let H = 700
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// GPA 小图：水平晶界 + 中心变形偶极斑
#let gpa-map(x0, y0, x1, y1, eps-txt, blobs: 2, arrows: 0) = {
  rect(x0, y0, x1, y1, fill: rgb("#8a8a8a"), stroke: black + 1.0pt)
  draw.line(P(x0, (y0 + y1) / 2), P(x1, (y0 + y1) / 2), stroke: rgb("#3a3a3a") + 2.2pt)
  // 中心亮/暗斑（应变偶极）
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  if blobs >= 1 {
    ell(cx - 16, cy - 10, 20, 14, fill: rgb("#5e5e5e"), stroke: none)
    ell(cx + 16, cy + 10, 20, 14, fill: rgb("#b8b8b8"), stroke: none)
  }
  if blobs >= 2 {
    ell(cx - 30, cy - 22, 26, 20, fill: rgb("#4a4a4a"), stroke: none)
    ell(cx + 30, cy + 22, 26, 20, fill: rgb("#cccccc"), stroke: none)
    ell(cx - 10, cy + 16, 14, 10, fill: rgb("#bcbcbc"), stroke: none)
  }
  // 黑色位错核（晶界上的小深斑）
  ell(cx - 22, cy - 2, 5, 4, fill: rgb("#222222"), stroke: none)
  ell(cx + 22, cy + 2, 5, 4, fill: rgb("#222222"), stroke: none)
  // ε_z 标注（白底）
  rect(x0 + 8, y1 - 40, x0 + 100, y1 - 10, fill: rgb("#3a3a3a"), stroke: none)
  txt(x0 + 54, y1 - 25, eps-txt, size: 6.1pt, fill: white)
  // 比例尺
  draw.line(P(x1 - 48, y1 - 18), P(x1 - 8, y1 - 18), stroke: white + 1.8pt)
  // 白色箭头（指向位错）
  for i in range(0, arrows) {
    let ax = cx + 60 + i * 26
    let ay = cy + 58 + i * 32
    arrow((ax, ay), (ax - 16, ay - 22), stroke: white + 1.6pt, fill: white, head: 8, wing: 3.4)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a)(b)(c) GPA 图 ===================
  gpa-map(56, 12, 262, 205, [$epsilon_z$ = 0.025], blobs: 0, arrows: 0)
  txt(64, 26, [(a)], size: 6.6pt, fill: white)
  gpa-map(282, 12, 488, 205, [$epsilon_z$ = 0.03], blobs: 1, arrows: 1)
  txt(290, 26, [(b)], size: 6.6pt, fill: white)
  gpa-map(508, 12, 714, 205, [$epsilon_z$ = 0.04], blobs: 2, arrows: 2)
  txt(516, 26, [(c)], size: 6.6pt, fill: white)

  // (a) 左侧色标
  rect(18, 62, 50, 200, fill: rgb("#f4f4f4"), stroke: rgb("#cccccc") + 0.8pt)
  txt(34, 52, [$Delta theta$（°）], size: 4.7pt)
  // 竖直渐变色带（用 8 段灰度近似）
  for k in range(0, 8) {
    let v = 30 + k * 28
    rect(28, 82 + k * 12, 40, 94 + k * 12, fill: rgb(v, v, v), stroke: none)
  }
  txt(44, 84, [8], size: 5.0pt, anchor: "west")
  txt(44, 142, [0], size: 5.0pt, anchor: "west")
  txt(44, 200, [−8], size: 5.0pt, anchor: "west")
  // 弯曲箭头（色标右侧）
  draw.line(..((44, 92), (50, 100), (50, 112), (44, 118)).map(p => P(p.at(0), p.at(1))), stroke: black + 1.2pt)
  draw.line(..((44, 160), (50, 168), (50, 180), (44, 188)).map(p => P(p.at(0), p.at(1))), stroke: black + 1.2pt)
  // 坐标轴箭头（c）
  arrow((620, 40), (640, 22), stroke: white + 1.5pt, fill: white, head: 8, wing: 3.4)
  txt(644, 26, [$y$], size: 5.0pt, fill: white)
  arrow((668, 42), (684, 24), stroke: white + 1.5pt, fill: white, head: 8, wing: 3.4)
  txt(686, 22, [$z$], size: 5.0pt, fill: white)

  // =================== (d) 原子尺度晶界 ===================
  rect(28, 238, 800, 690, fill: rgb("#d8d8d8"), stroke: black + 1.0pt)
  txt(40, 252, [(d)], size: 7.2pt)
  // 原子点阵（上下两晶粒，点阵取向略不同）
  for j in range(0, 31) {
    for i in range(0, 50) {
      let x = 46 + i * 15.1 + (if calc.rem(j, 2) == 1 { 7.55 } else { 0 })
      let y = 280 + j * 12.9
      if x < 792 and y < 682 {
        circ(x, y, 5.4, fill: rgb("#e8e8e8"), stroke: rgb("#b0b0b0") + 0.6pt)
      }
    }
  }
  // 水平晶界带（深色核心带）
  rect(34, 424, 796, 468, fill: rgb("#c4c4c4"), stroke: none)
  // Σ11 区域右侧略上下错动：重画上/下区域分隔
  // 界面上的位错核心（成排深色蝴蝶结/菱形）
  for k in range(0, 20) {
    let cx = 96 + k * 36
    let cy = 446
    if cx < 420 or cx > 500 {
      ln(((cx - 13, cy - 10), (cx, cy), (cx - 13, cy + 10), (cx - 9, cy)), close: true, fill: rgb("#555555"), stroke: rgb("#333333") + 1.0pt)
      ln(((cx + 13, cy - 10), (cx, cy), (cx + 13, cy + 10), (cx + 9, cy)), close: true, fill: rgb("#555555"), stroke: rgb("#333333") + 1.0pt)
    }
  }
  // Σ11 界面暗斑（发射位错后）
  for k in range(0, 4) {
    ell(450 + k * 32, 452 + k * 2, 12, 9, fill: rgb("#2a2a2a"), stroke: none)
  }
  // 倾侧线与 53°/58° 角
  draw.line(P(190, 282), P(250, 468), stroke: black + 1.8pt)
  draw.line(P(250, 468), P(320, 468), stroke: black + 1.0pt)
  txt(252, 416, [53°], size: 6.1pt)
  draw.line(P(716, 280), P(676, 468), stroke: black + 1.8pt)
  draw.line(P(676, 468), P(600, 468), stroke: black + 1.0pt)
  txt(646, 420, [58°], size: 6.1pt)
  // B、C 标注
  txt(256, 494, [$B$], size: 6.1pt)
  arrow((256, 480), (256, 462), stroke: black + 1.2pt, fill: black, head: 8, wing: 3.2)
  txt(304, 494, [$C$], size: 6.1pt)
  arrow((304, 480), (300, 462), stroke: black + 1.2pt, fill: black, head: 8, wing: 3.2)
  // 发射出的位错（Σ11 右侧斜向 ⊥ 列）
  for (x, y) in ((486, 384), (522, 372), (556, 384), (590, 396), (624, 412),
                 (498, 508), (534, 514), (570, 526), (606, 538), (642, 548)) {
    draw.line(P(x, y), P(x + 16, y + 22), stroke: black + 2.0pt)
    draw.line(P(x - 6, y + 8), P(x + 10, y - 6), stroke: black + 2.0pt)
  }
  // 两条指示箭头
  arrow((486, 500), (530, 560), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  // 底部文字
  rect(132, 580, 330, 646, fill: rgb("#f4f4f4"), stroke: rgb("#bbbbbb") + 0.8pt)
  txt(231, 602, [$Sigma$15 晶界], size: 6.6pt)
  txt(231, 628, [位错发射前], size: 6.1pt)
  rect(474, 580, 704, 646, fill: rgb("#f4f4f4"), stroke: rgb("#bbbbbb") + 0.8pt)
  txt(589, 602, [$Sigma$11 晶界], size: 6.6pt)
  txt(589, 628, [位错发射后], size: 6.1pt)
})
