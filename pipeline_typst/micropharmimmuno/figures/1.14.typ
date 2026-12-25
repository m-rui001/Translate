// =====================================================================
// 图 1.14 —— 血涂片与组织中的白细胞：
//   左：外周血涂片示意——红细胞、中性粒细胞(PMN)、单核细胞(monocytes)；
//   右：组织切片示意——巨噬细胞(macrophage，由单核细胞分化而来)
// 原图：1.14.jpg（930×360）；显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 930
#let H = 360
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let rbc = rgb("#dcb0b8")
#let rbcd = rgb("#b88490")
#let rbcl = rgb("#f0dce0")
#let mono = rgb("#d8c8e8")
#let monod = rgb("#a898c0")
#let mnuc = rgb("#5a2a70")
#let pmnc = rgb("#e0d0e8")
#let pmnn = rgb("#4a2a68")
#let tis = rgb("#e8b8d4")
#let tisd = rgb("#c088b0")
#let tnuc = rgb("#8a3a98")

// 红细胞（双凹圆盘）
#let rb(cx, cy, r: 15, rot: 0deg) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg + rot
    pts.push((cx + r * calc.cos(a), cy + r * 0.9 * calc.sin(a)))
  }
  curve(pts, fill: rbc, stroke: st(rbcd, 1.2pt), close: true)
  let pts2 = ()
  for i in range(14) {
    let a = i * 25.7deg + rot
    pts2.push((cx + r * 0.45 * calc.cos(a), cy + r * 0.4 * calc.sin(a)))
  }
  curve(pts2, fill: rgb("#e8c8cc"), stroke: none, close: true)
}

// 单核细胞（大细胞，肾形/分叶核，淡紫蓝胞质）
#let monocyte(cx, cy, r: 26) = {
  circle(cx, cy, r, fill: mono, stroke: st(monod, 1.4pt))
  // 肾形核（两个相连团块）
  curve(((cx - r * 0.5, cy - r * 0.3), (cx - r * 0.2, cy - r * 0.55), (cx + r * 0.05, cy - r * 0.2),
         (cx - r * 0.1, cy + r * 0.1), (cx - r * 0.45, cy + r * 0.25)),
        fill: mnuc, stroke: st(rgb("#3a1850"), 1.2pt), close: true)
  curve(((cx, cy - r * 0.1), (cx + r * 0.35, cy - r * 0.4), (cx + r * 0.55, cy - r * 0.05),
         (cx + r * 0.4, cy + r * 0.4), (cx + r * 0.05, cy + r * 0.45)),
        fill: mnuc, stroke: st(rgb("#3a1850"), 1.2pt), close: true)
  // 染色质浅斑
  circle(cx - r * 0.25, cy - r * 0.18, r * 0.1, fill: rgb("#7a4488"), stroke: none)
  circle(cx + r * 0.3, cy + r * 0.1, r * 0.12, fill: rgb("#7a4488"), stroke: none)
}

// 中性粒细胞（分叶核）
#let pmn(cx, cy, r: 19) = {
  circle(cx, cy, r, fill: pmnc, stroke: st(rgb("#a898b8"), 1.4pt))
  for (dx, dy) in ((-0.4, -0.2), (0.15, -0.42), (0.45, 0.05), (0.1, 0.45), (-0.35, 0.3), (0, 0.05)) {
    circle(cx + dx * r, cy + dy * r, r * 0.3, fill: pmnn, stroke: st(rgb("#2a1440"), 0.9pt))
  }
}

// 巨噬细胞（组织内，大而边界不规则，紫染）
#let macrophage(cx, cy, r: 40) = {
  let pts = ()
  for i in range(20) {
    let a = i * 18deg
    let rr = r * (1 + 0.22 * calc.sin(i * 2.1 + cx * 0.07) + 0.1 * calc.cos(i * 1.3))
    pts.push((cx + rr * calc.cos(a), cy + rr * 0.9 * calc.sin(a)))
  }
  curve(pts, fill: rgb("#e8ccd4"), stroke: st(rgb("#c898a4"), 1.6pt), close: true)
  // 细胞核（卵圆/肾形，深紫红）
  curve(((cx - r * 0.35, cy - r * 0.2), (cx - r * 0.05, cy - r * 0.45), (cx + r * 0.38, cy - r * 0.3),
         (cx + r * 0.45, cy + r * 0.05), (cx + r * 0.15, cy + r * 0.36), (cx - r * 0.28, cy + r * 0.3)),
        fill: tnuc, stroke: st(rgb("#5a1a68"), 1.4pt), close: true)
  circle(cx - r * 0.05, cy - r * 0.05, r * 0.16, fill: rgb("#b05ab8"), stroke: none)
  // 胞质空泡
  for (dx, dy, rr) in ((0.55, -0.2, 0.1), (-0.5, 0.3, 0.09), (0.3, 0.5, 0.08)) {
    circle(cx + dx * r, cy + dy * r, rr * r, fill: rgb("#f8eef2"), stroke: st(rgb("#d8b0bc"), 1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：外周血涂片 =================
  draw.rect(P(0, 30), P(444, 344), fill: rgb("#f8f6f2"), stroke: st(rgb("#8a8a8a"), 1.2pt))
  // 红细胞（散布）
  for (cx, cy, r, rot) in ((26, 60, 15, 10deg), (60, 72, 14, 30deg), (102, 60, 15, 0deg), (150, 62, 14, 40deg),
                           (196, 56, 15, 10deg), (240, 60, 14, 20deg), (284, 68, 15, 0deg), (326, 60, 14, 30deg),
                           (374, 66, 15, 10deg), (414, 58, 14, 0deg), (226, 92, 14, 20deg), (262, 98, 15, 0deg),
                           (298, 108, 14, 30deg), (396, 112, 15, 10deg), (430, 128, 14, 20deg),
                           (40, 118, 15, 0deg), (80, 122, 14, 30deg), (352, 142, 15, 10deg), (438, 170, 14, 0deg),
                           (42, 170, 14, 10deg), (82, 172, 15, 20deg), (120, 180, 14, 0deg), (160, 176, 15, 30deg),
                           (200, 190, 14, 10deg), (240, 196, 15, 0deg), (286, 188, 14, 20deg), (328, 200, 15, 10deg),
                           (372, 210, 14, 0deg), (412, 216, 15, 30deg), (20, 222, 15, 20deg), (60, 240, 14, 0deg),
                           (100, 258, 15, 10deg), (140, 248, 14, 30deg), (180, 264, 15, 0deg), (222, 278, 14, 20deg),
                           (262, 286, 15, 10deg), (304, 280, 14, 0deg), (348, 268, 15, 30deg), (390, 286, 14, 10deg),
                           (430, 270, 15, 0deg), (28, 286, 14, 10deg), (66, 306, 15, 20deg), (110, 316, 14, 0deg),
                           (154, 320, 15, 10deg), (198, 300, 14, 30deg), (240, 322, 15, 0deg), (286, 330, 14, 20deg),
                           (330, 322, 15, 10deg), (374, 330, 14, 0deg), (418, 322, 15, 30deg), (24, 326, 13, 0deg),
                           (60, 338, 12, 10deg), (408, 300, 12, 0deg), (356, 302, 13, 20deg),
                           (14, 132, 13, 10deg), (68, 156, 13, 20deg), (232, 148, 13, 0deg),
                           (306, 158, 13, 10deg), (392, 162, 14, 0deg), (436, 226, 12, 0deg)) {
    rb(cx, cy, r: r, rot: rot)
  }
  // 单核细胞（两个相邻）
  monocyte(150, 122, r: 27)
  monocyte(236, 148, r: 28)
  // 中性粒细胞（左中）
  pmn(82, 296, r: 20)

  // 标注（左图）
  txt(48, 10, [中性粒细胞], size: 9.4pt)
  draw.line(P(64, 22), P(78, 274), stroke: st(ink, 1.5pt))
  txt(238, 10, [红细胞], size: 9.4pt)
  draw.line(P(268, 22), P(252, 76), stroke: st(ink, 1.5pt))
  draw.line(P(282, 22), P(300, 90), stroke: st(ink, 1.5pt))
  txt(236, 352, [单核细胞], size: 9.4pt)
  draw.line(P(222, 342), P(212, 166), stroke: st(ink, 1.5pt))
  draw.line(P(238, 342), P(160, 140), stroke: st(ink, 1.5pt))

  // ================= 右：组织切片（巨噬细胞）=================
  draw.rect(P(470, 42), P(930, 330), fill: rgb("#f0d0dc"), stroke: st(rgb("#8a8a8a"), 1.2pt))
  // 背景组织基质（粉红纤维/细胞影）
  for i in range(30) {
    let px = 476 + calc.rem(i * 67, 444)
    let py = 48 + calc.rem(i * 43, 276)
    circle(px, py, 14 + calc.rem(i, 3) * 6, fill: rgb("#ecc0d0"), stroke: st(rgb("#dca8bc"), 1pt))
  }
  // 巨噬细胞（多个，粉紫大细胞）
  macrophage(560, 150, r: 44)
  macrophage(640, 160, r: 46)
  macrophage(750, 170, r: 48)
  macrophage(700, 96, r: 36)
  macrophage(844, 118, r: 38)
  macrophage(806, 236, r: 46)
  macrophage(906, 210, r: 40)
  macrophage(700, 262, r: 42)
  macrophage(614, 244, r: 38)
  macrophage(520, 250, r: 38)
  macrophage(862, 296, r: 34)
  // 散在深紫小核（淋巴细胞等）
  for (dx, dy) in ((500, 84), (588, 86), (668, 66), (742, 60), (800, 52), (868, 62), (920, 86),
                   (544, 206), (662, 210), (756, 216), (876, 166), (494, 174), (912, 274)) {
    circle(dx, dy, 8, fill: rgb("#8a3a98"), stroke: st(rgb("#4a1a5a"), 1pt))
  }
  // 标注 macrophage（两条引线指向上排巨噬细胞核）
  txt(700, 352, [巨噬细胞], size: 9.4pt)
  draw.line(P(686, 342), P(646, 144), stroke: st(ink, 1.5pt))
  draw.line(P(700, 342), P(748, 154), stroke: st(ink, 1.5pt))
})
