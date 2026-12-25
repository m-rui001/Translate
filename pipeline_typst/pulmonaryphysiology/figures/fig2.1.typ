// =====================================================================
// 图 2.1 —— 膈肌（下面观，Gray's Anatomy 经典解剖版画风格）
//            （CeTZ 手绘矢量重绘）
// 原图：figures/fig2.1.png（600×530 px）
// 内容：膈肌呈穹窿状肌片（粉红色），中央为三叶状白色腱性部分（Central Tendon：
//       Middle / Right / Left Leaflet）；周缘为肋软骨（Costal Cartilages）与肋弓；
//       可见腔静脉孔（Caval foramen）、食管裂孔（Esophageal hiatus）、主动脉裂孔
//       （Aortic hiatus，T12 水平）；下方为左、右膈脚（Right / Left Crus）、
//       腰肋弓（Lumbocostal arch）、腰方肌与腰大肌；左下方标出最后肋骨与
//       内脏小神经穿行孔（Opening for Lesser Splanchnic Nerve）。
// 说明：为手绘矢量示意，肌纤维走向、腱划与血管孔位置按原图像素量取近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 600
#let H = 530
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#1c1714")
#let MUSCLE = rgb("#d98d7a")
#let MUSCLE_DK = rgb("#7a3024")
#let TENDON = rgb("#f6f1e9")
#let TENDON_LN = rgb("#77706a")
#let BAND = rgb("#f1e2dd")
#let CRUS = rgb("#e4cbb6")
#let CRUS_LN = rgb("#5a4438")

// 文本辅助（默认居中）
#let t(x, y, body, size: 8pt, fill: INK, anchor: "center", weight: "regular", style: "normal", rot: 0deg) = {
  let tx = text(
    font: ("Times New Roman", "DejaVu Serif"),
    size: size,
    fill: fill,
    weight: weight,
    style: style,
    body,
  )
  if rot == 0deg {
    draw.content(P(x, y), anchor: anchor, tx)
  } else {
    draw.content(P(x, y), anchor: anchor, rotate(rot, reflow: true, tx))
  }
}

// 逐字形沿弧排布（用于 Costal Cartilages 弧形文字）
#let arc_text(chars, size: 8pt, style: "normal") = {
  for (ch, x, y, rot) in chars {
    t(x, y, ch, size: size, style: style, rot: rot)
  }
}

// Catmull-Rom 样条采样（闭合或开放）
#let cr(pts, n: 10, closed: false) = {
  let m = pts.len()
  let out = ()
  let segs = if closed { m } else { m - 1 }
  for i in range(segs) {
    let p0 = if closed { pts.at(calc.rem(i - 1 + m, m)) } else { pts.at(calc.max(i - 1, 0)) }
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = if closed { pts.at(calc.rem(i + 2, m)) } else { pts.at(calc.min(i + 2, m - 1)) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  if not closed { out.push(pts.last()) }
  out
}

// 闭合多边形（平滑或折线）
#let blob(pts, fill: none, stroke: none) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}
#let sblob(pts, fill: none, stroke: none, n: 10) = {
  draw.line(..cr(pts, n: n, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}
// 线段
#let seg(a, b, col: INK, th: 0.5pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th, cap: "round"))
}
// 二次贝塞尔曲线（用控制点弯曲的肌纤维/腱纤维）
#let quad(a, c, b, col: MUSCLE_DK, th: 0.4pt, n: 10) = {
  let out = ()
  for k in range(n + 1) {
    let s = k / n
    let x = (1 - s) * (1 - s) * a.at(0) + 2 * (1 - s) * s * c.at(0) + s * s * b.at(0)
    let y = (1 - s) * (1 - s) * a.at(1) + 2 * (1 - s) * s * c.at(1) + s * s * b.at(1)
    out.push(P(x, y))
  }
  draw.line(..out, stroke: (paint: col, thickness: th, cap: "round"))
}

// 椭圆（以采样多边形近似）
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  let pts = ()
  for k in range(48) {
    let th = 2 * calc.pi * k / 48
    pts.push(P(cx + rx * calc.cos(th), cy + ry * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 线性插值
#let lerp(a, b, s) = (a.at(0) + (b.at(0) - a.at(0)) * s, a.at(1) + (b.at(1) - a.at(1)) * s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 1. 肋软骨带（膈肌周缘的浅色软骨环，外侧与内侧两条弧围成）----------
  let outer = (
    (32, 425), (24, 350), (31, 272), (49, 197), (80, 138), (128, 88),
    (188, 54), (252, 35), (315, 28), (378, 35), (438, 53), (493, 88),
    (533, 137), (561, 198), (578, 273), (585, 350), (582, 425),
  )
  let inner = (
    (45, 418), (38, 350), (45, 275), (62, 204), (91, 147), (137, 98),
    (194, 66), (255, 47), (315, 41), (375, 47), (432, 65), (484, 99),
    (523, 146), (549, 207), (565, 278), (572, 352), (570, 415),
  )
  let band = outer + inner.rev()
  sblob(band, fill: BAND, stroke: (paint: INK, thickness: 1.1pt), n: 6)
  // 软骨带上的横向刻痕（软骨分节）
  for i in range(1, outer.len() - 1) {
    let a = outer.at(i)
    let b = inner.at(i)
    let a2 = lerp(a, outer.at(i - 1), 0.40)
    let b2 = lerp(b, inner.at(i - 1), 0.40)
    seg(lerp(a2, a, 0.15), lerp(b2, b, 0.85), col: rgb("#7c6a62"), th: 0.4pt)
  }

  // 两侧纵向切开的肋骨断面（原图左右缘的肋骨条）
  for (rx, ry0, ry1) in ((26, 282, 405), (590, 292, 430)) {
    let rib = ((rx - 9, ry0), (rx + 9, ry0 + 4), (rx + 10, ry1 - 6), (rx, ry1), (rx - 10, ry1 - 8))
    sblob(rib, fill: rgb("#efe6e2"), stroke: (paint: INK, thickness: 0.9pt), n: 5)
    for k in range(8) {
      let y = ry0 + 12 + k * 12
      seg((rx - 7, y), (rx + 7, y + 1), col: rgb("#8c7e78"), th: 0.35pt)
    }
  }

  // ---------- 2. 膈肌肌性穹窿（粉红色底）----------
  let dome = inner + (
    (560, 440), (520, 455), (470, 470), (430, 500), (360, 510),
    (300, 505), (250, 470), (200, 435), (140, 445), (80, 435), (45, 418),
  )
  draw.line(..cr(inner, n: 6).map(p => P(p.at(0), p.at(1))), stroke: none)
  sblob(dome, fill: MUSCLE, stroke: none, n: 5)

  // ---------- 3. 穹窿内（肋部）肌纤维：由周缘向中央腱呈放射状 ----------
  // 左侧：外缘点 → 左叶/中叶腱缘
  for i in range(15) {
    let s = i / 14
    // 外缘沿内侧弧（自左下 (45,418) 至顶部 (315,41)）
    let oa = if s < 0.5 { lerp((45, 418), (128, 108), s * 2) } else { lerp((128, 108), (270, 52), (s - 0.5) * 2) }
    let ia = if s < 0.5 { lerp((145, 350), (165, 230), s * 2) } else { lerp((165, 230), (268, 100), (s - 0.5) * 2) }
    let mid = lerp(oa, ia, 0.5)
    let ctrl = (mid.at(0) + 8 - 18 * s, mid.at(1) + 24 * (1 - s))
    quad(oa, ctrl, ia, col: MUSCLE_DK, th: if calc.rem(i, 3) == 0 { 0.7pt } else { 0.35pt })
  }
  // 右侧：对称放射
  for i in range(15) {
    let s = i / 14
    let oa = if s < 0.5 { lerp((570, 415), (495, 112), s * 2) } else { lerp((495, 112), (362, 52), (s - 0.5) * 2) }
    let ia = if s < 0.5 { lerp((450, 350), (440, 230), s * 2) } else { lerp((440, 230), (368, 102), (s - 0.5) * 2) }
    let mid = lerp(oa, ia, 0.5)
    let ctrl = (mid.at(0) - 8 + 18 * s, mid.at(1) + 24 * (1 - s))
    quad(oa, ctrl, ia, col: MUSCLE_DK, th: if calc.rem(i, 3) == 0 { 0.7pt } else { 0.35pt })
  }
  // 中央下部（腱下、脚旁）纵行肌纤维
  for i in range(12) {
    let x = 138 + i * 12
    let top = if x < 200 { 335 + (x - 138) * 0.4 } else if x < 290 { 380 } else { 330 }
    quad((x, top), (x - 3, top + 45), (x - 8, calc.min(430, top + 95)), col: MUSCLE_DK, th: 0.35pt)
  }
  for i in range(11) {
    let x = 362 + i * 12
    let top = if x < 440 { 330 } else { 360 }
    quad((x, top), (x + 4, top + 45), (x + 10, calc.min(420, top + 85)), col: MUSCLE_DK, th: 0.35pt)
  }

  // ---------- 4. 中央腱（三叶状白色腱膜）----------
  let tendon = (
    (268, 92), (315, 66), (366, 78), (405, 102), (424, 140), (426, 182),
    (455, 220), (478, 270), (470, 322), (436, 358), (392, 364), (346, 336),
    (314, 290), (290, 258), (262, 296), (236, 340), (196, 374), (150, 364),
    (124, 320), (132, 264), (162, 214), (206, 174), (234, 136), (250, 106),
  )
  sblob(tendon, fill: TENDON, stroke: (paint: INK, thickness: 1.1pt), n: 8)
  // 腱纤维：自中心 (312,182) 向腱缘放射的细灰线
  let tc = cr(tendon, n: 8, closed: true)
  for i in range(0, tc.len(), step: 3) {
    let p = tc.at(i)
    let a = lerp((312, 182), p, 0.10)
    let b = lerp((312, 182), p, 0.94)
    let d = ((p.at(0) - 312) * 0.08, (p.at(1) - 182) * 0.08)
    quad(a, (lerp(a, b, 0.5).at(0) + d.at(1), lerp(a, b, 0.5).at(1) - d.at(0)), b, col: TENDON_LN, th: if calc.rem(i, 9) == 0 { 0.5pt } else { 0.3pt })
  }
  // 中叶顶部的弧形腱划
  for k in range(5) {
    let r = 18 + k * 9
    let arc = ()
    for j in range(13) {
      let th = -65deg + j * 10deg
      arc.push(P(315 + r * calc.cos(th), 102 + r * 0.72 * calc.sin(th)))
    }
    draw.line(..arc, stroke: (paint: TENDON_LN, thickness: 0.3pt))
  }
  // 左右叶的长腱划
  for k in range(4) {
    quad((175 + k * 8, 345 - k * 14), (245 + k * 6, 270 - k * 10), (300 + k * 5, 215 + k * 10), col: TENDON_LN, th: 0.3pt)
    quad((448 - k * 8, 340 - k * 14), (392 - k * 6, 268 - k * 10), (338 - k * 5, 214 + k * 10), col: TENDON_LN, th: 0.3pt)
  }

  // ---------- 5. 左下角白色纤维区（腰肋三角 / 最后肋骨）----------
  let lwhite = (
    (46, 400), (72, 392), (110, 396), (150, 414), (186, 428),
    (208, 436), (196, 452), (160, 462), (112, 458), (70, 438), (48, 420),
  )
  sblob(lwhite, fill: rgb("#f4efea"), stroke: (paint: INK, thickness: 0.9pt), n: 6)
  for k in range(6) {
    quad((58, 408 + k * 4), (110, 420 + k * 5), (178 + k * 3, 440 + k * 2), col: rgb("#8a827a"), th: 0.3pt)
  }
  // 左下肌缘的暗色小裂孔（内脏小神经穿行处）
  draw.circle(P(163, 408), radius: 6 * u, fill: rgb("#3c342e"), stroke: (paint: INK, thickness: 0.8pt))
  // 右下角白色纤维区
  let rwhite = (
    (512, 408), (552, 406), (566, 420), (570, 446), (556, 470),
    (526, 476), (500, 462), (486, 438), (492, 420),
  )
  sblob(rwhite, fill: rgb("#f2ede8"), stroke: (paint: INK, thickness: 0.9pt), n: 6)
  for k in range(6) {
    quad((500 + k * 5, 420 + k * 3), (528 + k * 4, 440 + k * 3), (556 - k * 2, 462), col: rgb("#8a827a"), th: 0.3pt)
  }

  // ---------- 6. 膈脚（左、右膈脚）与后方腰椎 ----------
  // 腰椎（两脚之间可见的椎体与横突，浅褐色带横纹）
  let vert = ((283, 338), (338, 338), (342, 500), (280, 500))
  blob(vert, fill: rgb("#d8c8b4"), stroke: (paint: INK, thickness: 0.8pt))
  for k in range(13) {
    let y = 346 + k * 11.5
    seg((284, y), (340, y), col: rgb("#8c7a68"), th: 0.35pt)
  }
  // 横突（左侧两个、右侧两个）
  draw.line(..cr(((246, 420), (272, 432), (262, 448), (236, 440)), n: 5, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#eee6dc"), stroke: (paint: INK, thickness: 0.8pt))
  draw.line(..cr(((232, 474), (270, 480), (272, 494), (236, 490)), n: 5, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#eee6dc"), stroke: (paint: INK, thickness: 0.8pt))

  // 右膈脚（画面左侧的宽肌带，向上绕过食管裂孔）
  let rcrus = (
    (268, 506), (267, 455), (271, 408), (279, 365), (289, 325), (302, 286),
    (320, 254), (340, 230), (358, 220), (366, 230), (354, 244), (338, 262),
    (324, 288), (312, 318), (301, 354), (291, 396), (285, 446), (284, 506),
  )
  sblob(rcrus, fill: CRUS, stroke: (paint: INK, thickness: 1.1pt), n: 5)
  for k in range(9) {
    let x = 273 + k * 1.3
    quad((x, 500), (x - 2, 440), (x + 5 + k * 0.5, 380 - k * 6), col: CRUS_LN, th: 0.35pt)
  }
  // 左膈脚（画面右侧的窄肌带）
  let lcrus = (
    (332, 506), (333, 452), (336, 400), (341, 352), (350, 322), (363, 306),
    (371, 314), (360, 334), (355, 366), (353, 410), (355, 458), (357, 506),
  )
  sblob(lcrus, fill: CRUS, stroke: (paint: INK, thickness: 1.1pt), n: 5)
  for k in range(6) {
    let x = 338 + k * 3
    quad((x, 502), (x + 2, 430), (x + 6 + k, 332), col: CRUS_LN, th: 0.35pt)
  }
  // 两脚底端共同的腱性融合部
  draw.line(..cr(((262, 506), (300, 500), (342, 502), (362, 508), (340, 516), (296, 517), (266, 514)), n: 6, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c9b29e"), stroke: (paint: INK, thickness: 1pt))

  // ---------- 7. 腰大肌与腰方肌（右下前方肌腹）----------
  let psoas = (
    (352, 420), (372, 402), (404, 398), (432, 416), (446, 452), (448, 494),
    (420, 506), (384, 504), (360, 486), (348, 456),
  )
  sblob(psoas, fill: rgb("#dfa08f"), stroke: (paint: INK, thickness: 1.1pt), n: 6)
  for k in range(8) {
    let x = 364 + k * 9
    quad((x, 420 + k * 2), (x + 3, 460), (x - 2 + k * 2, 502), col: MUSCLE_DK, th: 0.45pt)
  }
  let quad_m = (
    (434, 424), (462, 410), (496, 414), (522, 440), (534, 472),
    (512, 488), (478, 486), (448, 466),
  )
  sblob(quad_m, fill: rgb("#dfa08f"), stroke: (paint: INK, thickness: 1.1pt), n: 6)
  for k in range(7) {
    let x = 448 + k * 10
    quad((x, 426 + k * 2), (x + 8, 452), (x + 10 + k * 2, 486), col: MUSCLE_DK, th: 0.45pt)
  }

  // ---------- 8. 三个裂孔 ----------
  // 腔静脉孔（Caval foramen，中央偏左的深色圆孔）
  draw.circle(P(280, 173), radius: 24 * u, fill: rgb("#101c24"), stroke: (paint: rgb("#2a2a2a"), thickness: 1.2pt))
  draw.circle(P(280, 173), radius: 19 * u, fill: none, stroke: (paint: rgb("#4a5a62"), thickness: 0.6pt))
  // 食管裂孔（Esophageal hiatus，斜椭圆形，内含收缩的食管腔）
  draw.line(..cr(((325, 206), (334, 187), (346, 194), (351, 214), (346, 233), (334, 240), (324, 230)), n: 8, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f4efe6"), stroke: (paint: INK, thickness: 1.2pt))
  draw.line(..cr(((331, 212), (337, 198), (343, 210), (341, 224), (334, 230), (330, 220)), n: 6, closed: true).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#2a221c"), stroke: none)
  // 主动脉裂孔（Aortic hiatus，圆环内见主动脉横断面，约 T12 水平）
  ell(320, 310, 24, 29, fill: rgb("#ead8c4"), stroke: (paint: INK, thickness: 1.2pt))
  draw.circle(P(320, 307), radius: 16 * u, fill: rgb("#7c2b27"), stroke: (paint: INK, thickness: 1pt))
  draw.circle(P(320, 307), radius: 10 * u, fill: rgb("#9c3a34"), stroke: none)

  // ---------- 9. 腰肋弓 / 弓状韧带（左下缘与内侧小弓）----------
  // 内侧弓状韧带（LUMBOCOSTAL ARCH）：圆形小窝，内有横纹
  ell(236, 362, 17, 27, fill: rgb("#d3cbc1"), stroke: (paint: INK, thickness: 1pt))
  for k in range(5) {
    let y = 343 + k * 9
    let half = 14 * calc.sqrt(calc.max(0, 1 - ((y - 362) / 27) * ((y - 362) / 27)))
    seg((236 - half, y), (236 + half, y), col: rgb("#7a726a"), th: 0.35pt)
  }
  // 外侧弓状韧带（LAT. LUMBOCOSTAL ARCH）：左下缘的弧形腱弓
  draw.line(..cr(((126, 458), (156, 442), (190, 420), (222, 404)), n: 8).map(p => P(p.at(0), p.at(1))), stroke: (paint: INK, thickness: 1.2pt))
  draw.line(..cr(((124, 464), (154, 449), (190, 428), (224, 410)), n: 8).map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#8a7e74"), thickness: 0.5pt))

  // ---------- 10. 所有文字标注 ----------
  // 顶部：剑突 + 引线
  t(322, 12, [剑突], size: 8.5pt, style: "italic")
  seg((320, 21), (320, 31), col: INK, th: 0.6pt)
  ell(316, 29, 27, 5, fill: rgb("#f3e6e2"), stroke: (paint: INK, thickness: 1pt))

  // 弧形：肋软骨（Costal Cartilages）
  arc_text((
    ("C", 110, 152, -58deg), ("o", 118, 136, -54deg), ("s", 128, 119, -50deg),
    ("t", 140, 102, -47deg), ("一个", 154, 86, -43deg), ("l", 170, 70, -40deg),
  ), size: 8.5pt)
  arc_text((
    ("C", 384, 46, 24deg), ("一个", 397, 50, 28deg), ("r", 411, 55, 32deg),
    ("t", 426, 62, 36deg), ("i", 440, 70, 40deg), ("l", 453, 79, 44deg),
    ("一个", 467, 90, 47deg), ("g", 481, 103, 50deg), ("e", 494, 117, 52deg),
    ("s", 507, 132, 54deg),
  ), size: 8.5pt)

  // 中央腱及其三叶
  t(316, 76, [中叶], size: 9pt, style: "italic")
  t(257, 138, [中枢], size: 10pt, style: "italic", rot: 26deg)
  t(362, 137, [腱], size: 10pt, style: "italic", rot: -18deg)
  t(178, 282, [右叶], size: 9pt, style: "italic", rot: -62deg)
  t(452, 242, [左叶], size: 9pt, style: "italic", rot: 62deg)

  // 腔静脉孔 / 食管裂孔 / 主动脉裂孔
  t(238, 190, [腔静脉], size: 7pt, style: "italic", rot: 62deg)
  t(262, 220, [孔], size: 7pt, style: "italic", rot: 34deg)
  t(322, 205, [食管], size: 6.5pt, style: "italic", rot: -70deg)
  t(358, 220, [裂孔], size: 6.5pt, style: "italic", rot: 58deg)
  t(294, 282, [主动脉], size: 6.5pt, style: "italic", rot: -58deg)
  t(351, 276, [裂孔], size: 6.5pt, style: "italic", rot: 58deg)

  // 膈脚、腰椎、肌肉
  t(292, 405, [右脚], size: 7.5pt, style: "italic", rot: -84deg)
  t(345, 405, [左脚], size: 7.5pt, style: "italic", rot: 80deg)
  t(302, 362, [腰部], size: 5.5pt, style: "italic")
  t(303, 374, [T12], size: 4.8pt, style: "italic")
  t(340, 327, [1], size: 5pt)
  t(331, 385, [2], size: 5pt)
  t(300, 432, [3], size: 5pt)
  t(300, 476, [4], size: 5pt)
  t(398, 442, [P S O 一个 S], size: 7pt)
  t(398, 457, [M 一个 J O R], size: 7pt)
  t(467, 440, [Q U 一个 D R 一个 T U S], size: 6pt, rot: 18deg)
  t(471, 455, [L U M B O R U M], size: 6pt, rot: 18deg)

  // 左下：内侧/外侧腰肋弓、横突、最后肋骨、小神经穿行孔
  t(210, 361, [腰肋], size: 3.8pt, weight: "bold", rot: -72deg)
  t(238, 336, [弓], size: 3.8pt, weight: "bold", rot: -6deg)
  t(262, 380, [横突], size: 6.5pt, style: "italic", rot: -10deg)
  t(170, 447, [外侧腰肋弓], size: 5.5pt, weight: "bold", rot: -32deg)
  t(86, 472, [末肋], size: 8.5pt, style: "italic")
  t(112, 494, [孔用于小内脏神经], size: 8.5pt, style: "italic")
  seg((218, 488), (218, 412), col: INK, th: 0.5pt)
})
