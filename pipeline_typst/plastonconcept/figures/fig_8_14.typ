// =====================================================================
// 图 8.14 —— 微柱压缩前后的 TEM 形貌（a1–b2）与载荷-位移曲线（c）
// 原图：figures/fig_8_14.png（1018×1336）
// (a1)(a2)(b1)(b2) 为微柱试样的明场 TEM 矢量示意（保留 150 nm 标尺、
// 111 / 1̄11 箭头与滑移带白箭头）；(c) 为两组加载-卸载曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 1018
#let H = 1336
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// (c) 映射：x 268–760（0–180 nm），左 y 1200（0）–839（50 µN），右轴 0–5
#let px(v) = 268 + v / 180 * 492
#let py(v) = 1200 - v / 50 * 361

// 微柱 TEM 示意：白色背景 + 中部深色微柱
#let pillar(x0, y0, x1, y1, variant: 0) = {
  let w = x1 - x0
  let h = y1 - y0
  rect(x0, y0, x1, y1, fill: white, stroke: none)
  // 左右压头（深色块）
  ln(((x0 + 2, y0 + h * 0.10), (x0 + w * 0.16, y0 + h * 0.10), (x0 + w * 0.16, y0 + h * 0.72), (x0 + 2, y0 + h * 0.66)), close: true, fill: rgb("#202020"), stroke: none)
  ln(((x1 - 2, y0 + h * 0.15), (x1 - w * 0.26, y0 + h * 0.20), (x1 - w * 0.26, y0 + h * 0.72), (x1 - 2, y0 + h * 0.86)), close: true, fill: rgb("#202020"), stroke: none)
  // 中间微柱（灰色，略呈束腰）
  ln(((x0 + w * 0.15, y0 + h * 0.31), (x0 + w * 0.42, y0 + h * 0.34), (x0 + w * 0.72, y0 + h * 0.34), (x1 - w * 0.25, y0 + h * 0.26), (x1 - w * 0.25, y0 + h * 0.72), (x0 + w * 0.70, y0 + h * 0.73), (x0 + w * 0.42, y0 + h * 0.73), (x0 + w * 0.15, y0 + h * 0.74)), close: true, fill: rgb("#8c8c8c"), stroke: rgb("#444444") + 1.0pt)
  // 左端暗块与中段亮区
  ln(((x0 + w * 0.15, y0 + h * 0.35), (x0 + w * 0.26, y0 + h * 0.35), (x0 + w * 0.26, y0 + h * 0.73), (x0 + w * 0.15, y0 + h * 0.74)), close: true, fill: rgb("#383838"), stroke: none)
  ln(((x0 + w * 0.40, y0 + h * 0.36), (x0 + w * 0.68, y0 + h * 0.36), (x0 + w * 0.68, y0 + h * 0.72), (x0 + w * 0.40, y0 + h * 0.72)), close: true, fill: rgb("#b4b4b4"), stroke: none)
  // 滑移带斜线
  let nslip = if variant == 1 { 6 } else { 4 }
  for i in range(0, nslip) {
    let t = i / (nslip - 1)
    draw.line(P(x0 + w * (0.42 + 0.04 * t), y0 + h * (0.42 + 0.20 * t)), P(x0 + w * (0.56 + 0.04 * t), y0 + h * (0.38 + 0.20 * t)), stroke: rgb("#5a5a5a") + 1.4pt)
  }
  // 150 nm 标尺（文字收在画幅内）
  draw.line(P(x1 - w * 0.30, y1 - h * 0.22), P(x1 - w * 0.06, y1 - h * 0.22), stroke: black + 3.2pt)
  txt(x1 - w * 0.18, y1 - h * 0.11, [150 nm], size: 15pt)
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a1) ============
  txt(40, 42, [(a1)], size: 18pt)
  pillar(8, 62, 500, 360, variant: 0)
  // 白色小箭头（顶部）
  for dx in (0, 16) {
    arrow((110 + dx, 165), (140 + dx, 195), stroke: black + 1.2pt, fill: white, head: 16, wing: 6)
  }
  // 111 / 1̄11 箭头
  txt(196, 338, [$overline(1)$11], size: 15pt)
  txt(196, 372, [111], size: 15pt)
  arrow((238, 342), (282, 358), stroke: black + 1.4pt, head: 11, wing: 5)
  arrow((238, 368), (282, 362), stroke: black + 1.4pt, head: 11, wing: 5)

  // ============ (a2) ============
  txt(570, 42, [(a2)], size: 18pt)
  pillar(535, 62, 1008, 360, variant: 1)

  // ============ (b1) ============
  txt(40, 455, [(b1)], size: 18pt)
  pillar(8, 470, 500, 768, variant: 2)
  for dy in (0, 22) {
    arrow((252, 600 + dy), (198, 600 + dy), stroke: black + 1.2pt, fill: white, head: 16, wing: 6)
  }
  txt(196, 745, [$overline(1)$11], size: 15pt)
  txt(196, 779, [111], size: 15pt)
  arrow((238, 749), (282, 765), stroke: black + 1.4pt, head: 11, wing: 5)
  arrow((238, 775), (282, 769), stroke: black + 1.4pt, head: 11, wing: 5)

  // ============ (b2) ============
  txt(570, 455, [(b2)], size: 18pt)
  pillar(535, 470, 1008, 768, variant: 3)
  for dy in (0, 22) {
    arrow((1008 - 188, 590 + dy), (1008 - 247, 590 + dy), stroke: black + 1.2pt, fill: white, head: 16, wing: 6)
  }

  // ============ (c) 载荷-位移曲线 ============
  txt(252, 868, [(c)], size: 18pt)
  rect(300, 839, 760, 1200, stroke: black + 1.6pt)
  for i in range(0, 4) {
    draw.line(P(px(i * 50), 1200), P(px(i * 50), 1200 - 11), stroke: black + 1.4pt)
    txt(px(i * 50), 1234, str(i * 50), size: 14.5pt)
  }
  for i in range(0, 6) {
    draw.line(P(300, py(i * 10)), P(300 + 11, py(i * 10)), stroke: black + 1.4pt)
    txt(288, py(i * 10), str(i * 10), size: 14.5pt, anchor: "east")
  }
  // 右轴 0–5
  for i in range(0, 6) {
    draw.line(P(760, 1200 - i / 5 * 361), P(760 - 11, 1200 - i / 5 * 361), stroke: black + 1.4pt)
    txt(774, 1200 - i / 5 * 361, str(i), size: 14.5pt, anchor: "west")
  }
  txt(208, 1040, [载荷，$P$ / µN], size: 14pt, rot: -90deg)
  txt(822, 1020, [流变应力，$sigma_f$ / GPa], size: 14pt, rot: 90deg)
  txt(530, 1288, [位移，$h$ / nm], size: 15.5pt)

  // 低载荷组（循环 1）
  let loops1 = (
    ((0, 0), (2, 5), (4, 5), (3, 1)),
    ((10, 0), (12, 5), (15, 6), (17, 2), (19, 0)),
    ((20, 0), (26, 8), (31, 15), (36, 20), (40, 23), (42, 23), (43, 12), (44, 21), (47, 25), (50, 25), (51, 18), (52, 0), (56, 0), (60, 10), (64, 20), (68, 23), (72, 23), (73, 14), (74, 2)),
  )
  for seg in loops1 {
    ln(seg.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 2.6pt)
  }
  // 高载荷组（循环 2）
  let loops2 = (
    ((95, 0), (100, 2), (106, 12), (112, 22), (117, 25), (121, 30), (122, 15), (124, 28), (130, 39), (131, 30), (132, 1), (138, 1), (142, 22), (145, 38), (148, 48), (150, 47), (151, 32), (152, 10), (153, 1)),
  )
  for seg in loops2 {
    ln(seg.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 2.6pt)
  }
  // 离散点
  for (x, y) in ((16, 3), (28, 2), (34, 6), (38, 8), (45, 5), (55, 4), (62, 12), (70, 7), (95, 6), (92, 11), (115, 8), (125, 20), (135, 6), (147, 42), (149, 39), (152, 20)) {
    circ(px(x), py(y), 3.2, fill: black, stroke: none)
  }
  // 箭头 1、2 与标注
  txt(px(35), py(32), [1], size: 17pt)
  arrow((px(39), py(33)), (px(39), py(27)), stroke: black + 1.8pt, head: 12, wing: 5)
  txt(px(126), py(46), [2], size: 17pt)
  arrow((px(137), py(46)), (px(137), py(38)), stroke: black + 1.8pt, head: 12, wing: 5)
})
