// 图 14.9 环境 DNA（eDNA）用于研究水生寄生虫的应用（等轴测景观 + 3 个珊瑚色放大圈）
// 原图 1250 × 1296 px。等轴测景观块（远山、丘陵、河流、网箱、渔船、鱼群、海豚、地层剖面）上叠加
// 3 个珊瑚色粗环放大圈与引线：Risk assessment（风险评估，左上）、Monitor alien parasites（监测外来寄生虫，右）、
// Detect parasite diversity（检测寄生虫多样性，左下），圈内为显式手绘的浮游细胞/寄生虫/孢子/蠕虫。
#set page(width: 13.0cm, height: 13.478cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1296
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 13.0cm / W

#let INK = rgb("#141a20")
#let CORAL = rgb("#e16968")
#let GREEN = rgb("#3fab95")
#let GREEN2 = rgb("#2f9884")
#let WATERTOP = rgb("#bfe4e8")
#let TAN = rgb("#fbce7c")
#let TEALC = rgb("#1bb7b2")

// ───────────── 基础助手 ─────────────
#let poly(pts, fill: none, stroke: INK, th: 1.2pt, close: true) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: (paint: stroke, thickness: th, join: "round"),
)
#let ell(cx, cy, rx, ry, ang: 0, fill: white, th: 1.2pt, stroke: INK) = {
  let rad = ang * 1deg
  let pts = range(0, 36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    (cx + ex * calc.cos(rad) - ey * calc.sin(rad), cy + ex * calc.sin(rad) + ey * calc.cos(rad))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: stroke, thickness: th))
}
#let cr(pts, n: 8) = {
  let out = ()
  let k = pts.len()
  for i in range(0, k - 1) {
    let p0 = pts.at(if i == 0 { 0 } else { i - 1 })
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(if i + 2 < k { i + 2 } else { k - 1 })
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f = (a, b, c, d) => 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.last())
  out
}
// 线性插值点
#let lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
#let mix(c1, c2, t) = rgb(
  int(c1.components().at(0) * 255 * (1 - t) + c2.components().at(0) * 255 * t),
  int(c1.components().at(1) * 255 * (1 - t) + c2.components().at(1) * 255 * t),
  int(c1.components().at(2) * 255 * (1 - t) + c2.components().at(2) * 255 * t),
)

// 小鱼（与图 14.4 同款）：nose 在 (x,y)，s 缩放，flip=1 朝左
#let sfish(x, y, s: 0.9, flip: -1, body: rgb("#2b9e88"), belly: white, ol: rgb("#16323a"), th: 1.1pt) = {
  let M(pts) = pts.map(q => (x + q.at(0) * s * flip, y + q.at(1) * s))
  draw.line(..M(((46, -3), (64, -13), (57, 0), (64, 13), (46, 3))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((0, 0), (12, -8), (34, -10), (48, -3), (48, 3), (34, 10), (12, 8))).map(p => P(p.at(0), p.at(1))), close: true, fill: body, stroke: (paint: ol, thickness: th))
  draw.line(..M(((9, 2), (24, 6), (40, 3))).map(p => P(p.at(0), p.at(1))), stroke: (paint: belly, thickness: 2.4 * s * px, cap: "round"))
  draw.line(..M(((26, -4), (38, -2))).map(p => P(p.at(0), p.at(1))), stroke: (paint: ol, thickness: 1.0 * s * px, cap: "round"))
  ell(x + 11 * s * flip, y - 2 * s, 2.4 * s, 2.4 * s, ang: 0, fill: white, th: 0.4pt, stroke: white)
}

// 树：深绿树冠 + 深色树干
#let tree(x, y, h) = {
  draw.line(P(x, y), P(x, y - 22 * h), stroke: (paint: rgb("#1d3a32"), thickness: 3.2 * h * px, cap: "round"))
  ell(x - 9 * h, y - 26 * h, 12 * h, 16 * h, ang: -15, fill: GREEN2, th: 1.0pt, stroke: rgb("#123a32"))
  ell(x + 8 * h, y - 34 * h, 13 * h, 18 * h, ang: 15, fill: GREEN2, th: 1.0pt, stroke: rgb("#123a32"))
  ell(x, y - 44 * h, 14 * h, 17 * h, ang: 0, fill: GREEN2, th: 1.0pt, stroke: rgb("#123a32"))
}
#let bush(x, y, s) = {
  ell(x, y, 11 * s, 8 * s, ang: 0, fill: GREEN2, th: 1.0pt, stroke: rgb("#123a32"))
  ell(x + 8 * s, y - 4 * s, 9 * s, 7 * s, ang: 0, fill: GREEN2, th: 1.0pt, stroke: rgb("#123a32"))
}

// 水鸟（白色身体 + 青色翅 + 黑喙）
#let bird(x, y, s) = {
  ell(x, y, 13 * s, 11 * s, ang: -25, fill: white, th: 1.1pt, stroke: rgb("#1b2a30"))
  ell(x - 7 * s, y + 2 * s, 11 * s, 7 * s, ang: -35, fill: rgb("#1bb7b2"), th: 1.0pt, stroke: rgb("#1b2a30"))
  ell(x + 10 * s, y - 14 * s, 8 * s, 8 * s, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#1b2a30"))
  poly(((x + 16 * s, y - 14 * s), (x + 28 * s, y - 11 * s), (x + 16 * s, y - 8 * s)), fill: rgb("#f0c23c"), th: 0.9pt, stroke: rgb("#1b2a30"))
  ell(x + 12 * s, y - 16 * s, 1.6 * s, 1.6 * s, ang: 0, fill: rgb("#1b2a30"), th: 0.2pt, stroke: rgb("#1b2a30"))
  draw.line(P(x - 2 * s, y + 8 * s), P(x - 2 * s, y + 17 * s), stroke: (paint: rgb("#1b2a30"), thickness: 1.0pt))
}

// 标注文字与箭头
#let lab(x, y, body, size: 9.4pt, fill: rgb("#0d0d0d")) = draw.content(P(x, y), text(size: size, weight: "bold", fill: fill, body), anchor: "north-west")
#let headup(x, y) = draw.line(..((x - 8, y + 14), (x, y), (x + 8, y + 14)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: rgb("#0d0d0d"), thickness: 1.3pt))

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (13.0cm, -13.478cm), fill: white, stroke: none)

  // ═════════════ 远山（三座紫色山峰） ═════════════
  poly(((400, 392), (512, 150), (538, 172), (588, 392)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((512, 150), (538, 172), (588, 392), (552, 392)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))
  poly(((535, 394), (622, 210), (682, 182), (735, 90), (805, 185), (805, 394)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((735, 90), (805, 185), (805, 394), (762, 394)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))
  poly(((803, 394), (888, 182), (920, 190), (1018, 394)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((920, 190), (1018, 394), (960, 394)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))

  // ═════════════ 等轴测地块 ═════════════
  let L = (18, 500)
  let B = (480, 402)
  let R = (1247, 478)
  let F = (625, 690)
  let L2 = (18, 673)
  let F2 = (625, 858)
  let R2 = (1247, 692)

  // 顶面（水面底色）
  poly((L, B, R, F), fill: WATERTOP, th: 0pt, stroke: WATERTOP)
  // 绿色丘陵（顶面后部 + 右侧）
  let land = ((18, 500), (480, 402), (480, 372), (535, 356), (620, 368), (700, 382), (780, 372), (840, 378), (930, 384), (1000, 396), (1180, 430), (1247, 478), (1090, 545), (960, 592), (820, 632), (750, 660), (712, 690), (690, 640), (668, 590), (700, 540), (742, 490), (736, 450), (700, 416), (672, 388), (620, 368), (535, 356), (480, 372), (480, 402), (445, 412))
  poly(land, fill: GREEN, th: 0pt, stroke: GREEN)
  poly(((840, 640), (1060, 560), (1120, 590), (820, 660), (750, 660), (780, 630)), fill: GREEN2, th: 0pt, stroke: GREEN2)
  // 河流（黄褐河岸 + 浅蓝水面）
  let riverC = ((690, 405), (740, 455), (766, 505), (746, 555), (706, 600), (670, 640), (640, 675))
  let rp = cr(riverC)
  draw.line(..rp.map(p => P(p.at(0), p.at(1))), stroke: (paint: TAN, thickness: 66 * px, cap: "round", join: "round"))
  draw.line(..rp.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#bfe4e8"), thickness: 50 * px, cap: "round", join: "round"))
  // 左侧岸线黄褐色沙滩带
  poly(((18, 500), (445, 412), (480, 402), (520, 408), (420, 430), (60, 512)), fill: TAN, th: 0pt, stroke: TAN)

  // 左侧水体剖面（浅青 → 深青渐变）
  let wcols = (rgb("#9ad1ce"), rgb("#84c0c2"), rgb("#66a8b0"), rgb("#3d8f9b"), rgb("#1c7483"), rgb("#0b6473"))
  for i in range(0, 6) {
    let t0 = i / 6
    let t1 = (i + 1) / 6
    poly((lerp(L, L2, t0), lerp(F, F2, t0), lerp(F, F2, t1), lerp(L, L2, t1)), fill: wcols.at(i), th: 0pt, stroke: wcols.at(i))
  }
  // 右侧沉积地层剖面
  let scols = (rgb("#815844"), rgb("#744d3b"), rgb("#633b37"), rgb("#542d30"), rgb("#3a1a1e"))
  for i in range(0, 5) {
    let t0 = i / 5
    let t1 = (i + 1) / 5
    poly((lerp(F, F2, t0), lerp(R, R2, t0), lerp(R, R2, t1), lerp(F, F2, t1)), fill: scols.at(i), th: 0pt, stroke: scols.at(i))
  }
  poly(((760, 790), (960, 740), (1040, 750), (840, 820)), fill: rgb("#8a5f48"), th: 0pt, stroke: rgb("#8a5f48"))
  // 前角深青色竖条
  poly(((625, 690), (712, 664), (712, 846), (625, 858)), fill: rgb("#213d45"), th: 0pt, stroke: rgb("#213d45"))
  // 地块轮廓线
  for seg in ((L, F), (F, R), (F, F2), (L, L2), (R, R2), (L2, F2), (F2, R2)) {
    draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: (paint: rgb("#173038"), thickness: 1.3pt))
  }

  // ═════════════ 丘陵植被 ═════════════
  for t in ((355, 392, 0.85), (382, 372, 0.95), (430, 394, 0.8), (462, 398, 0.75), (520, 386, 0.85), (560, 420, 0.85), (620, 400, 0.85), (668, 404, 0.75), (720, 412, 0.75), (790, 414, 0.7), (860, 408, 0.7), (970, 440, 0.8), (1020, 428, 0.8), (1090, 470, 0.85), (1150, 472, 0.8), (1210, 450, 0.85)) {
    tree(t.at(0), t.at(1), t.at(2))
  }
  for b in ((390, 452), (470, 442), (560, 452), (770, 462), (980, 492), (1080, 520)) {
    bush(b.at(0), b.at(1), 0.8)
  }
  // 河岸芦苇
  for rr in ((760, 430), (770, 470), (748, 512), (730, 548), (700, 586), (680, 620)) {
    draw.line(P(rr.at(0), rr.at(1)), P(rr.at(0) + 2, rr.at(1) - 28), stroke: (paint: rgb("#1d5a4c"), thickness: 1.3pt, cap: "round"))
    draw.line(P(rr.at(0) + 1, rr.at(1) - 16), P(rr.at(0) - 7, rr.at(1) - 24), stroke: (paint: rgb("#1d5a4c"), thickness: 1.3pt, cap: "round"))
  }
  // 河岸岩石 + 蓝色小亭/采样箱
  poly(((905, 520), (918, 502), (938, 506), (946, 526), (926, 533)), fill: rgb("#7a2f2a"), th: 1.1pt, stroke: rgb("#3a1512"))
  poly(((948, 494), (974, 487), (1002, 494), (1002, 512), (974, 519), (948, 512)), fill: rgb("#2b6f9a"), th: 1.1pt, stroke: rgb("#123048"))
  ell(966, 484, 6, 7, ang: 0, fill: rgb("#f4c9a0"), th: 1.0pt, stroke: rgb("#123048"))

  // ═════════════ 水面设施与船只 ═════════════
  // 网箱
  let cx0 = 390
  let cy0 = 560
  ell(cx0, cy0, 68, 16, ang: 0, fill: none, th: 1.4pt, stroke: rgb("#2a3a44"))
  ell(cx0, cy0, 61, 13, ang: 0, fill: none, th: 1.1pt, stroke: rgb("#2a3a44"))
  for k in range(0, 14) {
    let x = 326 + k * 9.8
    let q = (x - cx0) / 68
    let yt2 = cy0 + 13 * calc.sqrt(calc.max(0, 1 - q * q))
    let yb2 = cy0 + 62 + 7 * calc.sqrt(calc.max(0, 1 - q * q))
    draw.line(P(x, yt2), P(x, yb2), stroke: (paint: rgb("#3a4a54"), thickness: 0.75pt))
  }
  draw.line(..cr(((324, 574), (344, 618), (390, 636), (436, 618), (456, 574))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2a3a44"), thickness: 1.3pt))
  // 红色渔船
  poly(((428, 590), (448, 622), (552, 624), (560, 588)), fill: CORAL, th: 1.5pt, stroke: rgb("#1a1a1a"))
  poly(((492, 566), (500, 550), (538, 550), (544, 566)), fill: rgb("#4a6c8e"), th: 1.4pt, stroke: rgb("#1a1a1a"))
  draw.rect(P(496, 546), P(544, 552), fill: rgb("#4a6c8e"), stroke: (paint: rgb("#1a1a1a"), thickness: 1.3pt))
  draw.rect(P(508, 534), P(520, 547), fill: rgb("#4a6c8e"), stroke: (paint: rgb("#1a1a1a"), thickness: 1.2pt))
  for wx in (508, 524) { ell(wx, 560, 4.5, 4.5, ang: 0, fill: rgb("#cbe9ec"), th: 0.9pt, stroke: rgb("#1a1a1a")) }
  for rc in (538, 552) {
    ell(rc, 610, 10, 10, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#1a1a1a"))
    ell(rc, 610, 4.5, 4.5, ang: 0, fill: rgb("#1bb7b2"), th: 0.7pt, stroke: rgb("#1a1a1a"))
  }
  // 河上小白船 + 小艇
  for sb in ((626, 470), (660, 476)) {
    ell(sb.at(0), sb.at(1), 17, 7, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#1a1a1a"))
    draw.line(P(sb.at(0) - 6, sb.at(1) - 3), P(sb.at(0) + 8, sb.at(1) - 5), stroke: (paint: rgb("#1bb7b2"), thickness: 1.4pt))
  }
  for sb in ((588, 588), (618, 598)) {
    poly(((sb.at(0) - 15, sb.at(1)), (sb.at(0) - 7, sb.at(1) + 8), (sb.at(0) + 12, sb.at(1) + 7), (sb.at(0) + 16, sb.at(1) - 2)), fill: rgb("#7fd0c8"), th: 1.1pt, stroke: rgb("#1a3a3a"))
  }
  // 远处河面三只小船（红/蓝/青）
  poly(((1120, 500), (1130, 518), (1168, 518), (1175, 499)), fill: CORAL, th: 1.1pt, stroke: rgb("#1a1a1a"))
  ell(1148, 496, 10, 6, ang: 0, fill: rgb("#2b6f9a"), th: 1.0pt, stroke: rgb("#123048"))
  poly(((1182, 508), (1190, 522), (1218, 522), (1223, 507)), fill: rgb("#1bb7b2"), th: 1.1pt, stroke: rgb("#1a3a3a"))
  ell(1200, 504, 5, 6, ang: 0, fill: rgb("#f4c9a0"), th: 0.9pt, stroke: rgb("#1a3a3a"))
  // 水鸟
  bird(517, 512, 0.95)
  bird(553, 524, 0.72)
  bird(745, 572, 1.15)

  // ═════════════ 左侧水体剖面：鱼群与海豚 ═════════════
  for f in ((250, 672, 1.1, -1), (207, 722, 1.05, -1), (280, 760, 1.0, -1), (468, 782, 1.1, -1), (525, 700, 0.9, -1), (585, 705, 0.85, 1), (610, 728, 0.8, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#2fb8a8"), belly: rgb("#eaf5f5"), ol: rgb("#143038"), th: 1.2pt)
  }
  sfish(600, 610, s: 0.85, flip: 1, body: rgb("#a6d4dc"), belly: rgb("#eff7f8"), ol: rgb("#143038"), th: 1.1pt)
  // 小型深色鱼群
  for f in ((118, 668), (128, 690), (158, 682), (176, 658), (192, 676), (232, 650), (252, 700), (270, 688), (290, 706), (306, 720), (318, 742), (338, 732), (354, 750), (368, 736), (378, 768), (398, 760), (406, 782), (424, 770), (438, 790), (450, 752), (462, 735), (478, 758), (490, 744), (506, 766), (520, 735), (534, 715), (312, 760), (330, 782), (352, 800), (376, 808), (400, 800), (420, 815), (444, 800), (462, 812), (486, 798), (508, 806), (150, 700), (168, 722), (186, 706)) {
    sfish(f.at(0), f.at(1), s: 0.52, flip: -1, body: rgb("#2b3d48"), belly: rgb("#9ab4b8"), ol: rgb("#0f1c22"), th: 0.85pt)
  }
  // 气泡/鱼卵
  for b in ((104, 660), (112, 700), (126, 736), (226, 648), (248, 694), (262, 652), (282, 678), (292, 716), (314, 752), (260, 782), (376, 660), (408, 668), (448, 636)) {
    ell(b.at(0), b.at(1), 8, 5.5, ang: 0, fill: rgb("#7fd0d8"), th: 0.9pt, stroke: rgb("#1a5a66"))
  }
  // 两只跃起的海豚（大 + 小）
  let dolphin(x, y, s) = {
    let pts = ((x, y), (x + 28 * s, y - 26 * s), (x + 62 * s, y - 40 * s), (x + 95 * s, y - 34 * s), (x + 112 * s, y - 16 * s), (x + 108 * s, y - 2 * s), (x + 84 * s, y + 10 * s), (x + 50 * s, y + 14 * s), (x + 18 * s, y + 10 * s), (x, y + 6 * s))
    poly(cr(pts), fill: rgb("#6a93a8"), th: 1.5pt, stroke: rgb("#1c2e3a"))
    poly(cr(((x + 18 * s, y + 8 * s), (x + 50 * s, y + 12 * s), (x + 86 * s, y + 8 * s), (x + 100 * s, y + 2 * s), (x + 70 * s, y + 2 * s), (x + 36 * s, y + 4 * s))), fill: rgb("#e8f2f4"), th: 1.0pt, stroke: rgb("#1c2e3a"))
    poly(((x + 56 * s, y - 38 * s), (x + 74 * s, y - 62 * s), (x + 86 * s, y - 36 * s)), fill: rgb("#6a93a8"), th: 1.4pt, stroke: rgb("#1c2e3a"))
    poly(((x + 2 * s, y + 2 * s), (x - 26 * s, y - 12 * s), (x - 10 * s, y + 6 * s), (x - 24 * s, y + 24 * s), (x + 6 * s, y + 12 * s)), fill: rgb("#6a93a8"), th: 1.4pt, stroke: rgb("#1c2e3a"))
    ell(x + 102 * s, y - 10 * s, 2.6 * s, 2.6 * s, ang: 0, fill: rgb("#10202a"), th: 0.3pt, stroke: rgb("#10202a"))
  }
  dolphin(538, 742, 1.0)
  dolphin(566, 792, 0.62)

  // ═════════════ 三个珊瑚色放大圈（从景观中取样放大） ═════════════
  // 引线 + 景观中的小取样圈（先画在放大圈之下，避免压住圆内生物）
  draw.line(P(244, 398), P(288, 688), stroke: (paint: CORAL, thickness: 3.2pt, cap: "round"))
  draw.circle(P(330, 708), radius: 34 * u, fill: none, stroke: (paint: CORAL, thickness: 2.6pt))
  draw.line(P(748, 648), P(882, 752), stroke: (paint: CORAL, thickness: 3.2pt, cap: "round"))
  draw.circle(P(640, 560), radius: 32 * u, fill: none, stroke: (paint: CORAL, thickness: 2.6pt))
  draw.line(P(474, 870), P(592, 780), stroke: (paint: CORAL, thickness: 3.2pt, cap: "round"))
  draw.circle(P(536, 752), radius: 32 * u, fill: none, stroke: (paint: CORAL, thickness: 2.6pt))

  // ── 放大圈 1：Risk assessment（左上，圆心 197,224，半径 185） ──
  let bigc(cx, cy, r) = {
    // 圆内底色（中青），上部叠一层浅青椭圆模拟原图自上而下的渐变
    draw.circle(P(cx, cy), radius: (r - 8) * u, fill: rgb("#74c0c0"), stroke: none)
    ell(cx, cy - r * 0.25, r - 24, r * 0.52, ang: 0, fill: rgb("#9bd6d2").transparentize(40%), th: 0.2pt, stroke: rgb("#9bd6d2").transparentize(40%))
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: CORAL, thickness: 4.0pt))
  }
  bigc(197, 224, 185)
  // 圈内：浮游细胞、孢子、棒状细菌
  ell(110, 105, 12, 7, ang: -25, fill: rgb("#bfe4ea"), th: 1.2pt, stroke: rgb("#173038"))
  ell(110, 155, 8, 8, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  ell(110, 155, 4, 4, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  // Y 形细胞（三条臂）
  let ycell(cx, cy, s, ang) = {
    let a = ang * 1deg
    for k in range(0, 3) {
      let th = a + k * 120 * 1deg + 60 * 1deg
      let ex = cx + 22 * s * calc.cos(th)
      let ey = cy + 22 * s * calc.sin(th)
      draw.line(P(cx, cy), P(ex, ey), stroke: (paint: white, thickness: 5.0 * s * px, cap: "round"))
    }
    ell(cx, cy, 8 * s, 8 * s, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  }
  ycell(190, 92, 1.0, -80)
  ycell(270, 340, 1.0, -100)
  ycell(150, 285, 0.9, -85)
  // 白色卵（内含 2 个青色卵裂球）
  ell(310, 120, 21, 25, ang: 20, fill: white, th: 1.3pt, stroke: rgb("#173038"))
  ell(303, 110, 6, 6, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(317, 130, 6, 6, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(325, 205, 12, 12, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(323, 203, 5, 5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(180, 357, 10, 10, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(178, 355, 4.5, 4.5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  // 带刺白色椭圆
  ell(135, 292, 18, 12, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  for k in range(0, 14) {
    let a = k * 360 / 14 * 1deg
    draw.line(P(135 + 19 * calc.cos(a), 292 + 13 * calc.sin(a)), P(135 + 25 * calc.cos(a), 292 + 18 * calc.sin(a)), stroke: (paint: rgb("#173038"), thickness: 0.9pt))
  }
  // 白色棒状细菌
  for r in ((65, 120, 12, 4.5, 75), (140, 185, 22, 5, 10), (195, 205, 18, 5, 10), (300, 260, 16, 5, 80), (170, 290, 20, 5, -20), (215, 345, 22, 5, 40), (245, 365, 16, 6, -25), (270, 215, 14, 5, -50), (70, 150, 10, 4, 85)) {
    let rad = r.at(4) * 1deg
    let c = calc.cos(rad)
    let sn = calc.sin(rad)
    let pts = ((-r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, r.at(3) / 2), (-r.at(2) / 2, r.at(3) / 2)).map(q => (r.at(0) + q.at(0) * c - q.at(1) * sn, r.at(1) + q.at(0) * sn + q.at(1) * c))
    poly(pts, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  }
  ell(245, 270, 14, 11, ang: -20, fill: rgb("#a6d9d6"), th: 1.1pt, stroke: rgb("#173038"))
  ell(92, 320, 8, 8, ang: 0, fill: rgb("#7fd0d8"), th: 1.1pt, stroke: rgb("#173038"))
  ell(330, 245, 8, 6, ang: 20, fill: rgb("#a6d9d6"), th: 1.0pt, stroke: rgb("#173038"))

  // ── 放大圈 2：Detect parasite diversity（左下，圆心 363,1045，半径 185） ──
  bigc(363, 1045, 185)
  // C 形白色蠕虫（体内波浪线与青斑）
  let cworm = ((300, 1000), (288, 970), (300, 935), (335, 915), (370, 918), (395, 935), (392, 960), (372, 972), (345, 970), (330, 985), (335, 1010), (360, 1022), (392, 1018))
  draw.line(..cr(cworm).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#173038"), thickness: 30 * px, cap: "round", join: "round"))
  draw.line(..cr(cworm).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 24 * px, cap: "round", join: "round"))
  for k in range(0, 3) {
    draw.line(..cr(((318 + k * 16, 930 + k * 2), (306 + k * 16, 955), (322 + k * 16, 975))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#173038"), thickness: 1.3pt, cap: "round"))
  }
  ell(330, 902, 9, 7, ang: 25, fill: rgb("#7fd0d8"), th: 1.0pt, stroke: rgb("#173038"))
  // 白色卵（2 个青色卵裂球）
  ell(470, 1015, 28, 16, ang: -15, fill: white, th: 1.3pt, stroke: rgb("#173038"))
  ell(460, 1008, 7, 7, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(476, 1018, 7, 7, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(455, 935, 11, 11, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(452, 932, 5, 5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(230, 1033, 8, 8, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  ell(230, 1033, 4, 4, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(295, 1190, 11, 11, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(298, 1188, 4.5, 4.5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  // 蓝色荚形孢子（带刺）
  ell(225, 1100, 15, 8, ang: -40, fill: rgb("#6a8fc0"), th: 1.1pt, stroke: rgb("#173038"))
  // 白色短棒
  for r in ((240, 985, 24, 5.5, -30), (355, 1078, 16, 5, 70), (440, 1142, 18, 5, 80), (320, 1082, 10, 4, 60)) {
    let rad = r.at(4) * 1deg
    let c = calc.cos(rad)
    let sn = calc.sin(rad)
    let pts = ((-r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, r.at(3) / 2), (-r.at(2) / 2, r.at(3) / 2)).map(q => (r.at(0) + q.at(0) * c - q.at(1) * sn, r.at(1) + q.at(0) * sn + q.at(1) * c))
    poly(pts, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  }
  ell(300, 1118, 9, 7, ang: 10, fill: rgb("#a6d9d6"), th: 1.0pt, stroke: rgb("#173038"))
  // 青色 S 形小蠕虫
  let sworm = ((380, 1128), (398, 1140), (392, 1158), (372, 1166), (354, 1172), (352, 1186), (368, 1192), (384, 1186))
  draw.line(..cr(sworm).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#173038"), thickness: 14 * px, cap: "round"))
  draw.line(..cr(sworm).map(p => P(p.at(0), p.at(1))), stroke: (paint: TEALC, thickness: 9 * px, cap: "round"))

  // ── 放大圈 3：Monitor alien parasites（右中，圆心 889,761，半径 185） ──
  bigc(889, 761, 185)
  // 白色带刺卵
  ell(830, 680, 24, 20, ang: 0, fill: white, th: 1.3pt, stroke: rgb("#173038"))
  for k in range(0, 16) {
    let a = k * 360 / 16 * 1deg
    draw.line(P(830 + 25 * calc.cos(a), 680 + 21 * calc.sin(a)), P(830 + 32 * calc.cos(a), 680 + 27 * calc.sin(a)), stroke: (paint: rgb("#173038"), thickness: 0.9pt))
  }
  ell(855, 740, 15, 15, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  for k in range(0, 14) {
    let a = k * 360 / 14 * 1deg
    draw.line(P(855 + 16 * calc.cos(a), 740 + 16 * calc.sin(a)), P(855 + 22 * calc.cos(a), 740 + 22 * calc.sin(a)), stroke: (paint: rgb("#173038"), thickness: 0.9pt))
  }
  ell(855, 740, 9, 9, ang: 0, fill: TEALC, th: 0.8pt, stroke: rgb("#173038"))
  // 白色大卵（2 个青色卵裂球）
  ell(962, 742, 30, 18, ang: -15, fill: white, th: 1.4pt, stroke: rgb("#173038"))
  ell(952, 734, 8, 8, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  ell(970, 748, 8, 8, ang: 0, fill: TEALC, th: 0.7pt, stroke: rgb("#173038"))
  // 右上小细胞与白色圆
  ell(855, 605, 9, 9, ang: 0, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  ell(853, 603, 4, 4, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(975, 620, 16, 11, ang: -20, fill: rgb("#bfe4ea"), th: 1.1pt, stroke: rgb("#173038"))
  // 白色卵（4 个彩色卵裂球）
  ell(810, 820, 28, 18, ang: -20, fill: white, th: 1.3pt, stroke: rgb("#173038"))
  for c in ((796, 822, TEALC), (810, 812, rgb("#4a5a9a")), (822, 818, rgb("#f5c26b")), (816, 830, rgb("#6a5a9a"))) {
    ell(c.at(0), c.at(1), 4.5, 4.5, ang: 0, fill: c.at(2), th: 0.6pt, stroke: rgb("#173038"))
  }
  // 白色小块 + 青色小体
  ell(810, 792, 13, 8, ang: -20, fill: rgb("#a6d9d6"), th: 1.1pt, stroke: rgb("#173038"))
  ell(800, 845, 15, 10, ang: 0, fill: TEALC, th: 1.1pt, stroke: rgb("#173038"))
  ell(920, 842, 22, 13, ang: -10, fill: white, th: 1.2pt, stroke: rgb("#173038"))
  ell(912, 838, 5, 5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(926, 845, 5, 5, ang: 0, fill: TEALC, th: 0.6pt, stroke: rgb("#173038"))
  ell(757, 650, 7, 7, ang: 0, fill: white, th: 1.0pt, stroke: rgb("#173038"))
  ell(920, 676, 8, 6, ang: 0, fill: rgb("#6a8fc0"), th: 1.0pt, stroke: rgb("#173038"))
  // 白色棒状细菌
  for r in ((930, 590, 28, 5.5, 15), (935, 690, 8, 16, 10), (655, 622, 18, 5, -35), (912, 746, 8, 20, 10), (1000, 610, 14, 5, 40), (930, 585, 16, 5, 15)) {
    let rad = r.at(4) * 1deg
    let c = calc.cos(rad)
    let sn = calc.sin(rad)
    let pts = ((-r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, -r.at(3) / 2), (r.at(2) / 2, r.at(3) / 2), (-r.at(2) / 2, r.at(3) / 2)).map(q => (r.at(0) + q.at(0) * c - q.at(1) * sn, r.at(1) + q.at(0) * sn + q.at(1) * c))
    poly(pts, fill: white, th: 1.1pt, stroke: rgb("#173038"))
  }

  // ═════════════ 三个珊瑚圈标题（黑色粗体） ═════════════
  lab(85, 8, [风险评估], size: 10.2pt)
  lab(710, 1006, [监测外来寄生虫], size: 10.2pt)
  lab(228, 1252, [检测寄生虫多样性], size: 10.2pt)
})
