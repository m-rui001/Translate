// 图 18.27　He⁺ 与 He²⁺ 飞行时间谱（左）及光电离截面比 σ²⁺/σ⁺（右）
// 左：通道板脉冲高度谱（0–2000），阶梯直方图+实心圆点（He²⁺）；
// 右：光子能量 75–410 eV 内 σ²⁺/σ⁺ (%)，含多组理论曲线（实线/虚线）与实验点。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1368
#let H = 600
#let w-cm = 16
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 平滑插值（输入/输出均为像素坐标点列）
#let smooth(pts, n: 6) = {
  let N = pts.len()
  let out = ()
  for i in range(0, N - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= N { pts.at(N - 1) } else { pts.at(i + 2) }
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f(k) = 0.5 * ((2 * p1.at(k)) + (-p0.at(k) + p2.at(k)) * t + (2 * p0.at(k) - 5 * p1.at(k) + 4 * p2.at(k) - p3.at(k)) * t2 + (-p0.at(k) + 3 * p1.at(k) - 3 * p2.at(k) + p3.at(k)) * t3)
      out.push((f(0), f(1)))
    }
  }
  out.push(pts.at(N - 1))
  out
}

// 绘制平滑曲线（像素坐标点列）
#let draw-curve(pts, stroke, n: 6) = {
  let sm = smooth(pts, n: n)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

// 虚线折线（像素坐标点列；按原图虚线感：各段独立绘制）
#let draw-dashed(pts, stroke, dash: (7, 6)) = {
  // 把折线按弧长切段，生成虚线
  let segs = ()
  let acc = 0.0
  let on = true
  let cur = (pts.at(0),)
  for i in range(1, pts.len()) {
    let a = pts.at(i - 1)
    let b = pts.at(i)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let pos = 0.0
    while pos < L {
      let step = if on { dash.at(0) - acc } else { dash.at(1) - acc }
      let e = calc.min(L, pos + step)
      if on {
        let pa = (a.at(0) + dx * pos / L, a.at(1) + dy * pos / L)
        let pb = (a.at(0) + dx * e / L, a.at(1) + dy * e / L)
        draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: stroke)
      }
      pos = e
      acc = 0.0
      on = not on
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")

  // ══════════════ 左面板：脉冲高度谱 ══════════════
  let LX0 = 80.5
  let LX1 = 694
  let LY0 = 36
  let LY1 = 509
  // 横轴 0…2000：0 在 80，2000 在 694
  let LX(v) = 80 + v / 2000 * 614
  // 纵轴 0…约 18500：0 在 509，10000 在 253（256 px）
  let LY(c) = 509 - c / 10000 * 256

  draw.rect(P(LX0, LY0), P(LX1, LY1), stroke: 1.1pt + ink, fill: none)

  // 左横轴刻度：每 100 一格，500 一标数字
  for k in range(0, 21) {
    let x = LX(k * 100)
    let len = if calc.rem(k, 5) == 0 { 11 } else { 6 }
    draw.line(P(x, LY1), P(x, LY1 - len), stroke: 0.9pt + ink)
    draw.line(P(x, LY1), P(x, LY1 + 3), stroke: 0.9pt + ink)
    if calc.rem(k, 5) == 0 {
      draw.content(P(x, 528), text(size: 9pt)[#(k * 100)])
    }
  }
  // 左纵轴刻度：每 1000 一格，0 与 10000 标数字
  for k in range(0, 19) {
    let y = LY(k * 1000)
    let len = if k == 0 or k == 10 { 11 } else { 6 }
    draw.line(P(LX0, y), P(LX0 + len, y), stroke: 0.9pt + ink)
  }
  draw.content(P(55, 503), text(size: 9pt)[0])
  draw.content(P(61, 255), text(size: 9pt)[10000], anchor: "east")
  // 左轴标题
  draw.content(P(554, 570), text(size: 10pt)[微通道板脉冲高度])
  draw.content(P(17, 143), text(size: 7.4pt, rotate(-90deg, reflow: true)[计数（任意单位）]))

  // 阶梯直方图：按原图 6 px bin 逐 bin 量取的顶部高度
  let hist = (
    (130, 498), (136, 498), (142, 496), (148, 494), (154, 490), (160, 486),
    (166, 478), (172, 476), (178, 466), (184, 458), (190, 440), (196, 434),
    (202, 402), (208, 400), (214, 380), (220, 358), (226, 334), (232, 304),
    (238, 274), (244, 244), (250, 212), (256, 180), (262, 154), (268, 122),
    (274, 90), (280, 74), (286, 68), (292, 60), (298, 56), (304, 56),
    (310, 64), (316, 76), (322, 100), (328, 122), (334, 158), (340, 184),
    (346, 222), (352, 230), (358, 290), (364, 300), (370, 350), (376, 372),
    (382, 402), (388, 396), (394, 404), (400, 436), (406, 426), (412, 448),
    (418, 452), (424, 456), (430, 460), (436, 465), (442, 470), (448, 474),
    (454, 478), (460, 482), (466, 485), (472, 488), (478, 490), (484, 492),
    (490, 494), (496, 495), (502, 497), (514, 499), (526, 501), (540, 502),
    (560, 503), (590, 505), (616, 506),
  )
  for i in range(0, hist.len() - 1) {
    let (x0, t0) = hist.at(i)
    let (x1, t1) = hist.at(i + 1)
    draw.line(P(x0, t0), P(x1, t0), P(x1, t1), stroke: 0.9pt + ink)
  }
  draw.line(P(130, 498), P(130, LY1), stroke: 0.9pt + ink)
  draw.line(P(616, 505), P(616, LY1), stroke: 0.9pt + ink)

  // He²⁺ 实验点（实心圆点）
  let Ldots = (
    (137, 501.5), (147, 500), (159, 492), (172, 481), (184, 468), (197, 444),
    (209, 404), (221, 380), (233, 343), (245, 277), (271, 173), (283, 117),
    (295, 79), (307, 88), (319.5, 84), (332, 147), (344, 188), (358, 233),
    (370, 305), (381, 375), (394, 397), (406, 421), (418, 441), (430, 457),
    (456, 464), (468, 464), (480, 469), (492, 472), (504, 471), (516, 475),
    (528, 483), (542, 479), (553, 491), (566, 495), (577, 496), (591, 501),
  )
  for (x, y) in Ldots {
    draw.circle(P(x, y), radius: 3.4 * u, fill: ink, stroke: none)
  }

  // 图例：上为 He¹⁺（实线），下为 He²⁺（圆点）
  draw.line(P(490, 127), P(508, 127), stroke: 1.1pt + ink)
  draw.content(P(519, 127), text(size: 10pt)[He#super[1+]], anchor: "west")
  draw.circle(P(498, 178), radius: 3.2 * u, fill: ink, stroke: none)
  draw.content(P(519, 178), text(size: 10pt)[He#super[2+]], anchor: "west")

  // ══════════════ 右面板：σ²⁺/σ⁺ ══════════════
  let RX0 = 839
  let RX1 = 1361
  let RY0 = 36
  let RY1 = 511.5
  // 横轴：E=100 eV 在 878，155.67 px / 100 eV
  let RX(E) = 878 + (E - 100) * 1.5567
  // 纵轴：0 在 511.5，1 单位 = 85.2 px
  let RY(v) = 511.5 - 85.2 * v

  draw.rect(P(RX0, RY0), P(RX1, RY1), stroke: 1.1pt + ink, fill: none)

  // 横轴刻度：每 10 eV 一格，100 eV 一标数字
  for k in range(8, 42) {
    let E = k * 10
    let x = RX(E)
    if x > RX0 and x < RX1 {
      let len = if calc.rem(k, 10) == 0 { 12 } else { 7 }
      draw.line(P(x, RY1), P(x, RY1 - len), stroke: 0.9pt + ink)
      if calc.rem(k, 10) == 0 {
        draw.content(P(x, 533), text(size: 9pt)[#E])
      }
    }
  }
  // 纵轴刻度：每 0.2 一格，1 一标数字
  for k in range(0, 28) {
    let v = k * 0.2
    let y = RY(v)
    if y > RY0 {
      let len = if calc.rem(k, 5) == 0 { 12 } else { 7 }
      draw.line(P(RX0, y), P(RX0 + len, y), stroke: 0.9pt + ink)
      if calc.rem(k, 5) == 0 {
        draw.content(P(826, y), text(size: 9pt)[#(k / 5)], anchor: "east")
      }
    }
  }
  // 右轴标题
  draw.content(P(780, 280), text(size: 10pt, rotate(-90deg, reflow: true)[σ#super[++] / σ#super[+] (%)]))
  draw.content(P(1110, 582), text(size: 10pt)[光子能量（eV）])

  // ── 理论曲线（像素坐标点列，按原图逐段量取）──
  // Pan & Kelly L（实线，峰值最高）
  let pkL = (
    (862, 507), (866, 480), (870, 440), (874, 381), (880, 358), (886, 335), (892, 305),
    (898, 255), (904, 215), (910, 193), (920, 169), (930, 145), (935, 118),
    (940, 97), (950, 87), (960, 80), (970, 74.5), (980, 70.5), (990, 68),
    (1000, 67), (1010, 66.8), (1020, 67.3), (1030, 68.8), (1040, 71), (1060, 75), (1080, 82), (1100, 88),
    (1120, 93), (1140, 100), (1160, 110), (1180, 121), (1200, 129), (1220, 136),
    (1240, 143), (1260, 149), (1280, 155), (1300, 162), (1320, 167), (1340, 173),
    (1356, 177),
  )
  draw-curve(pkL, 0.9pt + ink, n: 10)
  // Pan & Kelly A（虚线，峰值略低）
  let pkA = (
    (862, 507), (866, 475), (872, 430), (878, 400), (884, 368), (890, 342), (896, 320),
    (902, 302), (908, 288), (914, 272), (920, 255), (926, 235), (930, 192),
    (936, 150), (940, 124), (946, 115), (952, 109), (960, 101), (970, 95),
    (980, 89), (990, 85), (1000, 83), (1020, 79), (1040, 78), (1060, 80),
    (1080, 83), (1100, 88), (1120, 95), (1140, 99), (1160, 105), (1180, 108.5),
    (1200, 115.5), (1220, 121), (1240, 127.5), (1260, 133), (1280, 139),
    (1300, 145.5), (1320, 151), (1340, 156), (1356, 159),
  )
  // 先用 Catmull-Rom 平滑再逐段虚线
  let pkA-s = smooth(pkA, n: 8)
  draw-dashed(pkA-s, 0.8pt + ink, dash: (6, 5))

  // Tang and Shimamura（实线，中间平台最高）
  let tang = (
    (862, 507), (867, 470), (878, 420), (884, 375), (892, 335), (900, 305), (908, 282),
    (916, 262), (924, 242), (930, 225), (936, 205), (942, 188), (950, 179),
    (960, 176), (970, 175), (980, 174), (1000, 175), (1020, 177), (1040, 182),
    (1060, 187), (1080, 192), (1100, 197), (1120, 203), (1140, 208), (1160, 212),
    (1180, 216), (1200, 221), (1220, 225), (1240, 229), (1260, 233), (1280, 237),
    (1300, 241), (1320, 245), (1340, 248), (1356, 251),
  )
  draw-curve(tang, 0.9pt + ink, n: 10)
  // Hino et al A（实线，与 Tang 近乎平行）
  let hinoA = (
    (864, 507), (870, 470), (882, 420), (888, 378), (895, 342), (902, 312), (910, 288),
    (918, 268), (926, 248), (934, 228), (942, 214), (950, 202), (960, 197),
    (970, 197), (980, 200), (990, 203), (1000, 204), (1020, 203.5), (1040, 202.5),
    (1060, 202.5), (1080, 203.5), (1100, 207), (1120, 206), (1140, 208),
    (1160, 211), (1180, 217), (1200, 222), (1240, 231), (1280, 239), (1320, 247),
    (1356, 253),
  )
  draw-curve(hinoA, 0.9pt + ink, n: 10)
  // Hino et al L（虚线，位于最下方）
  let hinoL = (
    (866, 507), (872, 470), (888, 420), (896, 380), (904, 345), (912, 315), (920, 290),
    (928, 272), (936, 258), (944, 247), (952, 238), (960, 232), (970, 229),
    (980, 227), (1000, 226), (1020, 226), (1040, 227), (1060, 229), (1100, 233),
    (1140, 240), (1180, 245), (1200, 248), (1240, 254), (1280, 260), (1300, 263),
    (1320, 265), (1356, 270),
  )
  let hinoL-s = smooth(hinoL, n: 8)
  draw-dashed(hinoL-s, 0.8pt + ink, dash: (8, 6))

  // ── 实验数据点（实心圆点）──
  let Rdots = (
    (877.5, 319), (903, 272), (927, 237), (957, 215), (996, 199),
    (1035, 206), (1112, 223), (1190, 238), (1346, 274),
  )
  for (x, y) in Rdots {
    draw.circle(P(x, y), radius: 5.4 * u, fill: ink, stroke: none)
  }

  // ── 曲线标注与引线 ──
  draw.content(P(1006, 131), text(size: 7.4pt)[Tang 与], anchor: "west")
  draw.content(P(1004, 149), text(size: 7.4pt)[Shimamura [9]], anchor: "west")
  draw.line(P(1064.5, 158), P(1064.5, 178), stroke: 0.8pt + ink)

  draw.content(P(941, 274), text(size: 7.4pt)[Pont 与], anchor: "west")
  draw.content(P(941, 294), text(size: 7.4pt)[Shakeshaft [12]], anchor: "west")
  draw.line(P(964.5, 198), P(964.5, 262), stroke: 0.8pt + ink)

  draw.content(P(1222, 87), text(size: 7.4pt)[Pan 与], anchor: "west")
  draw.content(P(1222, 106), text(size: 7.4pt)[Kelly A [8,25]], anchor: "west")
  draw.content(P(1222, 168), text(size: 7.4pt)[Pan 与], anchor: "west")
  draw.content(P(1222, 188), text(size: 7.4pt)[Kelly L [8,25]], anchor: "west")
  draw.content(P(1214, 213), text(size: 7.4pt)[Hino 等 A], anchor: "west")
  draw.content(P(1236, 246), text(size: 7.4pt)[Hino 等], anchor: "west")
  draw.content(P(1246, 268), text(size: 7.4pt)[L [10,11]], anchor: "west")
})
