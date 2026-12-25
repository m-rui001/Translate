// 图 14.1 环境 DNA（eDNA）在水生生态系统中的应用（等轴测景观块）
// 原图 1670 × 1085 px。画面：远山、绿色丘陵与蜿蜒河流、水面（网箱、渔船、小船、水鸟、鱼群）、
// 左侧水体剖面（鱼群、气泡、两只跃起的海豚）与右侧沉积地层剖面；三处黑色/白色标注与箭头：
// Aquaculture（养殖）、Detect species diversity（检测物种多样性）、Monitor invasive species（监测入侵物种）。
#set page(width: 15.0cm, height: 9.745cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1085
#let u = 15.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = 15.0cm / W

#let INK = rgb("#141a20")
#let CORAL = rgb("#e16968")
#let GREEN = rgb("#3fab95")
#let GREEN2 = rgb("#2f9884")
#let WATERTOP = rgb("#bfe4e8")
#let TAN = rgb("#fbce7c")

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
  draw.rect((0pt, 0pt), (15.0cm, -9.745cm), fill: white, stroke: none)

  // ═════════════ 远山（三座紫色山峰，右侧有受光面） ═════════════
  poly(((560, 390), (690, 90), (722, 114), (775, 390)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((690, 90), (722, 114), (775, 390), (738, 390)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))
  poly(((715, 392), (830, 122), (900, 96), (985, 20), (1090, 132), (1090, 392)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((985, 20), (1090, 132), (1090, 392), (1035, 392)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))
  poly(((1088, 392), (1205, 130), (1250, 140), (1385, 392)), fill: rgb("#3c2e47"), th: 0pt, stroke: rgb("#3c2e47"))
  poly(((1250, 140), (1385, 392), (1310, 392)), fill: rgb("#494254"), th: 0pt, stroke: rgb("#494254"))

  // ═════════════ 等轴测地块 ═════════════
  let L = (5, 539)
  let B = (495, 398)
  let R = (1668, 528)
  let F = (795, 742)
  let L2 = (5, 814)
  let F2 = (795, 1082)
  let R2 = (1668, 815)

  // 顶面（水面底色）
  poly((L, B, R, F), fill: WATERTOP, th: 0pt, stroke: WATERTOP)

  // 绿色丘陵（顶面后部 + 右侧，沿山脊与河岸展开）
  let land = ((5, 539), (495, 398), (495, 368), (560, 346), (690, 362), (820, 380), (900, 368), (980, 375), (1080, 385), (1200, 420), (1380, 455), (1520, 480), (1668, 528), (1430, 598), (1210, 652), (1060, 692), (990, 724), (930, 742), (892, 682), (866, 622), (890, 562), (940, 506), (950, 462), (915, 420), (880, 392), (820, 380), (690, 362), (560, 346), (495, 368), (495, 398), (450, 410))
  poly(land, fill: GREEN, th: 0pt, stroke: GREEN)
  // 丘陵暗面（靠河岸/前缘的较深绿带）
  poly(((1100, 600), (1400, 545), (1440, 590), (1060, 690), (990, 722), (1020, 670)), fill: GREEN2, th: 0pt, stroke: GREEN2)

  // 蜿蜒河流：先铺黄褐色河岸，再铺浅蓝水面；从山脚流向地块前缘
  let riverC = ((900, 395), (952, 445), (1002, 495), (1016, 545), (982, 596), (924, 646), (892, 696), (876, 730), (896, 752))
  let rp = cr(riverC)
  draw.line(..rp.map(p => P(p.at(0), p.at(1))), stroke: (paint: TAN, thickness: 62 * px, cap: "round", join: "round"))
  draw.line(..rp.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#bfe4e8"), thickness: 46 * px, cap: "round", join: "round"))
  // 左侧岸线黄褐色沙滩带
  poly(((5, 539), (450, 410), (495, 398), (540, 404), (420, 430), (60, 548)), fill: TAN, th: 0pt, stroke: TAN)

  // 左侧水体剖面（自上而下由浅青渐变到深青）
  let wcols = (rgb("#9ad1ce"), rgb("#84c0c2"), rgb("#66a8b0"), rgb("#3d8f9b"), rgb("#1c7483"), rgb("#0b6473"))
  for i in range(0, 6) {
    let t0 = i / 6
    let t1 = (i + 1) / 6
    // 沿竖向进行的上下边插值
    let a = lerp(L, L2, t0)
    let b = lerp(F, F2, t0)
    let c = lerp(F, F2, t1)
    let d = lerp(L, L2, t1)
    poly((a, b, c, d), fill: wcols.at(i), th: 0pt, stroke: wcols.at(i))
  }
  // 右侧沉积地层剖面（棕/紫褐分层）
  let scols = (rgb("#815844"), rgb("#744d3b"), rgb("#633b37"), rgb("#542d30"), rgb("#3a1a1e"))
  for i in range(0, 5) {
    let t0 = i / 5
    let t1 = (i + 1) / 5
    let a = lerp(F, F2, t0)
    let b = lerp(R, R2, t0)
    let c = lerp(R, R2, t1)
    let d = lerp(F, F2, t1)
    poly((a, b, c, d), fill: scols.at(i), th: 0pt, stroke: scols.at(i))
  }
  // 地层中夹带的浅色透镜体（原图斜向棕色条纹）
  poly(((980, 860), (1180, 780), (1320, 790), (1090, 900)), fill: rgb("#8a5f48"), th: 0pt, stroke: rgb("#8a5f48"))
  poly(((1300, 720), (1500, 650), (1600, 680), (1380, 760)), fill: rgb("#6a4238"), th: 0pt, stroke: rgb("#6a4238"))
  // 前角深青色竖条（水体与地层的交界面）
  poly(((795, 742), (900, 706), (900, 1058), (795, 1082)), fill: rgb("#213d45"), th: 0pt, stroke: rgb("#213d45"))

  // 地块轮廓线（顶面两条前缘 + 竖棱 + 底边）
  for seg in ((L, F), (F, R), (F, F2), (L, L2), (R, R2), (L2, F2), (F2, R2)) {
    draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: (paint: rgb("#173038"), thickness: 1.3pt))
  }

  // ═════════════ 丘陵植被与河岸细节 ═════════════
  for t in ((432, 392, 1.0), (462, 372, 1.1), (520, 396, 0.9), (585, 386, 0.9), (648, 418, 0.95), (735, 398, 1.0), (800, 408, 0.9), (862, 404, 0.8), (910, 420, 0.8), (988, 430, 0.85), (1065, 452, 0.9), (1130, 500, 0.9), (1185, 480, 0.9), (1280, 458, 0.95), (1340, 472, 0.8), (1520, 468, 0.95), (1570, 476, 0.9)) {
    tree(t.at(0), t.at(1), t.at(2))
  }
  for b in ((470, 462), (560, 452), (700, 486), (770, 470), (1215, 550), (1245, 540), (1300, 520)) {
    bush(b.at(0), b.at(1), 0.9)
  }
  // 河岸芦苇（细竖茎 + 小叶）
  for rr in ((1005, 480), (1022, 505), (1038, 535), (1056, 566), (1075, 600), (1094, 640)) {
    draw.line(P(rr.at(0), rr.at(1)), P(rr.at(0) + 2, rr.at(1) - 34), stroke: (paint: rgb("#1d5a4c"), thickness: 1.4pt, cap: "round"))
    draw.line(P(rr.at(0) + 1, rr.at(1) - 20), P(rr.at(0) - 8, rr.at(1) - 30), stroke: (paint: rgb("#1d5a4c"), thickness: 1.4pt, cap: "round"))
  }
  // 红褐色岩石（右侧河岸）+ 蓝色采样箱/人物
  poly(((1190, 552), (1205, 530), (1228, 536), (1238, 558), (1215, 566)), fill: rgb("#7a2f2a"), th: 1.2pt, stroke: rgb("#3a1512"))
  poly(((1238, 520), (1268, 512), (1300, 520), (1300, 542), (1268, 550), (1238, 542)), fill: rgb("#2b6f9a"), th: 1.2pt, stroke: rgb("#123048"))
  ell(1258, 508, 7, 8, ang: 0, fill: rgb("#f4c9a0"), th: 1.1pt, stroke: rgb("#123048"))
  draw.line(P(1258, 512), P(1258, 522), stroke: (paint: rgb("#123048"), thickness: 2pt))

  // ═════════════ 水面设施与船只 ═════════════
  // 网箱（左上水面）：两个同心椭圆环 + 竖向网线 + 底部弧线
  let cx0 = 455
  let cy0 = 576
  ell(cx0, cy0, 78, 19, ang: 0, fill: none, th: 1.5pt, stroke: rgb("#2a3a44"))
  ell(cx0, cy0, 70, 15, ang: 0, fill: none, th: 1.2pt, stroke: rgb("#2a3a44"))
  for k in range(0, 15) {
    let x = 380 + k * 10.8
    let q = (x - cx0) / 78
    let yt2 = cy0 + 15 * calc.sqrt(calc.max(0, 1 - q * q))
    let yb2 = cy0 + 76 + 8 * calc.sqrt(calc.max(0, 1 - q * q))
    draw.line(P(x, yt2), P(x, yb2), stroke: (paint: rgb("#3a4a54"), thickness: 0.8pt))
  }
  draw.line(..cr(((377, 590), (400, 640), (455, 660), (510, 640), (533, 590))).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2a3a44"), thickness: 1.4pt))
  // 红色渔船（船体 + 蓝色驾驶舱 + 两个救生圈）
  poly(((556, 620), (578, 658), (690, 660), (700, 618)), fill: CORAL, th: 1.6pt, stroke: rgb("#1a1a1a"))
  poly(((625, 592), (635, 574), (680, 574), (686, 592)), fill: rgb("#4a6c8e"), th: 1.5pt, stroke: rgb("#1a1a1a"))
  draw.rect(P(630, 570), P(685, 576), fill: rgb("#4a6c8e"), stroke: (paint: rgb("#1a1a1a"), thickness: 1.4pt))
  draw.rect(P(646, 556), P(660, 571), fill: rgb("#4a6c8e"), stroke: (paint: rgb("#1a1a1a"), thickness: 1.3pt))
  for wx in (644, 662) { ell(wx, 585, 5, 5, ang: 0, fill: rgb("#cbe9ec"), th: 1.0pt, stroke: rgb("#1a1a1a")) }
  for rc in (672, 688) {
    ell(rc, 640, 11, 11, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#1a1a1a"))
    ell(rc, 640, 5, 5, ang: 0, fill: rgb("#1bb7b2"), th: 0.8pt, stroke: rgb("#1a1a1a"))
  }
  // 河上的白色小船（两只）
  for sb in ((826, 470), (878, 476)) {
    ell(sb.at(0), sb.at(1), 20, 8, ang: 0, fill: white, th: 1.2pt, stroke: rgb("#1a1a1a"))
    draw.line(P(sb.at(0) - 8, sb.at(1) - 4), P(sb.at(0) + 10, sb.at(1) - 6), stroke: (paint: rgb("#1bb7b2"), thickness: 1.6pt))
  }
  // 河里的小青色鱼舟/小艇（两只）
  for sb in ((762, 588), (798, 600)) {
    poly(((sb.at(0) - 18, sb.at(1)), (sb.at(0) - 8, sb.at(1) + 9), (sb.at(0) + 14, sb.at(1) + 8), (sb.at(0) + 20, sb.at(1) - 2)), fill: rgb("#7fd0c8"), th: 1.2pt, stroke: rgb("#1a3a3a"))
  }
  // 远处河面的小船（红/蓝/青三只 + 人物）
  poly(((1500, 510), (1512, 532), (1560, 532), (1568, 508)), fill: CORAL, th: 1.2pt, stroke: rgb("#1a1a1a"))
  ell(1538, 504, 12, 7, ang: 0, fill: rgb("#2b6f9a"), th: 1.1pt, stroke: rgb("#123048"))
  poly(((1578, 522), (1588, 538), (1620, 538), (1626, 520)), fill: rgb("#1bb7b2"), th: 1.2pt, stroke: rgb("#1a3a3a"))
  ell(1600, 518, 6, 7, ang: 0, fill: rgb("#f4c9a0"), th: 1.0pt, stroke: rgb("#1a3a3a"))

  // 水鸟（3 只）
  bird(690, 540, 1.0)
  bird(738, 556, 0.75)
  bird(1012, 610, 1.25)

  // ═════════════ 左侧水体剖面：鱼群与海豚 ═════════════
  // 较大青绿色鱼（成鱼）
  for f in ((312, 715, 1.25, -1), (280, 800, 1.15, -1), (330, 862, 1.1, -1), (618, 902, 1.25, -1), (712, 690, 0.95, -1), (790, 700, 0.9, 1), (812, 735, 0.85, 1)) {
    sfish(f.at(0), f.at(1), s: f.at(2), flip: f.at(3), body: rgb("#2fb8a8"), belly: rgb("#eaf5f5"), ol: rgb("#143038"), th: 1.3pt)
  }
  // 浅蓝色大鱼（靠画面中部）
  sfish(640, 688, s: 0.9, flip: 1, body: rgb("#a6d4dc"), belly: rgb("#eff7f8"), ol: rgb("#143038"), th: 1.2pt)
  // 小型深色鱼群（成排，朝右）
  for f in ((160, 712), (170, 735), (205, 728), (228, 700), (250, 722), (300, 690), (330, 745), (350, 730), (375, 750), (395, 765), (405, 790), (430, 780), (450, 800), (470, 785), (480, 820), (510, 810), (520, 835), (545, 800), (560, 825), (575, 845), (600, 815), (615, 840), (640, 835), (660, 855), (680, 870), (555, 880), (585, 895), (625, 910), (650, 925), (680, 940), (500, 890), (520, 915), (540, 935), (455, 900), (470, 930), (590, 930)) {
    sfish(f.at(0), f.at(1), s: 0.55, flip: -1, body: rgb("#2b3d48"), belly: rgb("#9ab4b8"), ol: rgb("#0f1c22"), th: 0.9pt)
  }
  // 气泡/鱼卵（浅蓝小椭圆）
  for b in ((140, 700), (150, 745), (168, 790), (300, 690), (330, 748), (355, 700), (380, 730), (395, 775), (420, 820), (350, 890), (500, 700), (545, 710), (600, 670)) {
    ell(b.at(0), b.at(1), 9, 6, ang: 0, fill: rgb("#7fd0d8"), th: 1.0pt, stroke: rgb("#1a5a66"))
  }
  // 两只跃起的海豚（大 + 小，灰蓝色，白腹）
  let dolphin(x, y, s) = {
    // 身体弧（大弧 + 尾鳍 + 背鳍 + 吻部）
    let pts = ((x, y), (x + 28 * s, y - 26 * s), (x + 62 * s, y - 40 * s), (x + 95 * s, y - 34 * s), (x + 112 * s, y - 16 * s), (x + 108 * s, y - 2 * s), (x + 84 * s, y + 10 * s), (x + 50 * s, y + 14 * s), (x + 18 * s, y + 10 * s), (x, y + 6 * s))
    poly(cr(pts), fill: rgb("#6a93a8"), th: 1.6pt, stroke: rgb("#1c2e3a"))
    // 白腹
    poly(cr(((x + 18 * s, y + 8 * s), (x + 50 * s, y + 12 * s), (x + 86 * s, y + 8 * s), (x + 100 * s, y + 2 * s), (x + 70 * s, y + 2 * s), (x + 36 * s, y + 4 * s))), fill: rgb("#e8f2f4"), th: 1.0pt, stroke: rgb("#1c2e3a"))
    // 背鳍
    poly(((x + 56 * s, y - 38 * s), (x + 74 * s, y - 62 * s), (x + 86 * s, y - 36 * s)), fill: rgb("#6a93a8"), th: 1.5pt, stroke: rgb("#1c2e3a"))
    // 尾鳍
    poly(((x + 2 * s, y + 2 * s), (x - 26 * s, y - 12 * s), (x - 10 * s, y + 6 * s), (x - 24 * s, y + 24 * s), (x + 6 * s, y + 12 * s)), fill: rgb("#6a93a8"), th: 1.5pt, stroke: rgb("#1c2e3a"))
    // 眼
    ell(x + 102 * s, y - 10 * s, 2.6 * s, 2.6 * s, ang: 0, fill: rgb("#10202a"), th: 0.3pt, stroke: rgb("#10202a"))
  }
  dolphin(690, 892, 1.0)
  dolphin(730, 946, 0.62)

  // ═════════════ 标注与箭头 ═════════════
  // Aquaculture（黑色文字 + 折线箭头指向网箱）
  lab(35, 964, [水产养殖], size: 9.6pt)
  draw.line(..((248, 990), (312, 990), (312, 840)).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#0d0d0d"), thickness: 1.5pt))
  headup(312, 824)
  // Detect species diversity（两行黑字 + 长折线箭头指向鱼群）
  lab(235, 985, [检测物种], size: 9.6pt)
  lab(235, 1029, [多样性], size: 9.6pt)
  draw.line(..((480, 1048), (705, 1048), (705, 940)).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#0d0d0d"), thickness: 1.5pt))
  headup(705, 924)
  // Monitor invasive species（白色文字 + 白色箭头指向河流/鱼群）
  lab(908, 812, [监测入侵], size: 9.6pt, fill: rgb("#ffffff"))
  lab(908, 856, [物种], size: 9.6pt, fill: rgb("#ffffff"))
  draw.line(P(902, 800), P(902, 712), stroke: (paint: rgb("#ffffff"), thickness: 1.7pt))
  draw.line(..((895, 726), (902, 710), (909, 726)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: rgb("#ffffff"), thickness: 1.4pt))
})
