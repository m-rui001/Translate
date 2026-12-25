// =====================================================================
// 图 3.3 —— 混凝土表面的裂缝与腐蚀产物：三幅照片（S6、S11、S9），
// 依次对应 (a) Slight cracking（轻微开裂）、(b) Modest cracking（中度开裂）、
// (c) Severe cracking（严重开裂）。每幅照片顶部有白色刻度尺。
// 原图：figures/img/fig3_3.png（1552×266 px）
// 说明：照片以灰色混凝土块、白色裂缝/爆裂区与红褐色锈迹示意近似；
// 刻度尺、编号还原；子图说明随中文译本中文化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1552
#let H = 266
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 一幅混凝土裂缝照片：x0..x1；level 0–2 开裂程度；seed 纹理
// label 为照片内编号（S6/S11/S9）
#let crack-photo(x0, x1, level, seed, label) = {
  let y0 = 10
  let y1 = 210
  let w = x1 - x0
  let h = y1 - y0
  // 混凝土灰底
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(112), stroke: 0.4pt + luma(70))
  // 骨料与颗粒斑驳
  for i in range(0, 110) {
    let rx = x0 + 3 + calc.rem(i * 43 + seed * 17, int(w - 6))
    let ry = y0 + 18 + calc.rem(i * 29 + seed * 11, int(h - 24))
    let r = 0.8 + calc.rem(i * 7 + seed, 4) * 0.6
    draw.circle(P(rx, ry), radius: r * u, fill: (if calc.even(i) { luma(150) } else { luma(70) }).transparentize(45%), stroke: none)
  }
  // 顶部白色刻度尺（带黑刻度线与数字位置示意）
  draw.rect(P(x0, y0), P(x1, y0 + 36), fill: rgb("#f2f2ef"), stroke: 0.4pt + luma(90))
  for i in range(0, 46) {
    let xx = x0 + 4 + i * (w - 8) / 45
    let big = calc.even(i)
    draw.line(P(xx, y0 + 8), P(xx, y0 + (if big { 32 } else { 22 })), stroke: (if big { 0.8pt } else { 0.5pt }) + luma(30))
  }
  for i in range(0, 5) {
    draw.line(P(x0 + 20 + i * (w - 40) / 4, y0 + 14), P(x0 + 26 + i * (w - 40) / 4, y0 + 14), stroke: 0.9pt + luma(30))
  }
  // 裂缝主带：白色/浅灰（随 level 变宽变多）
  let cx = x0 + w * 0.52
  let cy = y0 + 116
  let bw = 16 + level * 22
  draw.line(P(x0, cy + 4), P(cx - w * 0.18, cy - 8), P(cx, cy + 6), P(cx + w * 0.2, cy - 8), P(x1, cy + 2), stroke: (bw * 0.55) * 1pt + luma(210))
  draw.line(P(x0, cy + 4), P(cx - w * 0.18, cy - 8), P(cx, cy + 6), P(cx + w * 0.2, cy - 8), P(x1, cy + 2), stroke: (bw * 0.3) * 1pt + luma(240))
  // 支裂缝（level 越高越多）
  if level >= 1 {
    draw.line(P(cx - w * 0.1, cy - 2), P(cx - w * 0.16, cy - 44), P(cx - w * 0.08, cy - 62), stroke: 1.4pt + luma(225))
    draw.line(P(cx + w * 0.12, cy), P(cx + w * 0.2, cy - 38), stroke: 1.2pt + luma(220))
  }
  if level >= 2 {
    draw.line(P(cx + w * 0.04, cy + 4), P(cx + w * 0.12, cy + 46), P(cx + w * 0.26, cy + 56), stroke: 2pt + luma(230))
    draw.line(P(cx - w * 0.22, cy - 6), P(cx - w * 0.32, cy - 40), P(cx - w * 0.26, cy - 58), stroke: 2.2pt + luma(232))
    // 爆裂剥落白区
    draw.line(P(cx - w * 0.34, cy - 54), P(cx - w * 0.12, cy - 46), P(cx - w * 0.04, cy - 24), P(cx - w * 0.2, cy - 14), P(cx - w * 0.34, cy - 28), close: true, fill: luma(222), stroke: 0.5pt + luma(180))
  }
  // 红褐色锈迹（沿裂缝渗出）
  for i in range(0, 16) {
    let rx = x0 + calc.rem(i * 53 + seed * 23, int(w - 10)) + 5
    let ry = cy + calc.rem(i * 17 + seed, 34) - 17
    draw.circle(P(rx, ry), radius: (2.0 + calc.rem(i * 5, 3)) * u, fill: rgb("#8a4a2a").transparentize(35%), stroke: none)
  }
  // 照片内编号
  draw.content(P(x0 + 66, y0 + 58), anchor: "center", text(font: "Times New Roman", size: 8pt, fill: rgb("#141414"))[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  crack-photo(14, 506, 0, 1, [S6])
  crack-photo(530, 1022, 1, 2, [S11])
  crack-photo(1046, 1538, 2, 3, [S9])

  // 子图说明
  for (x, s) in ((260, [(a) 轻微开裂]), (776, [(b) 中度开裂]), (1292, [(c) 严重开裂])) {
    draw.content(P(x, 240), anchor: "center", text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, fill: rgb("#141414"))[#s])
  }
})
