// =====================================================================
// 图 5.4  单殖吸虫（多后吸器类）生殖系统结构模式图
// 原图 810 x 825 px；坐标沿用原图像素（左上原点，y 向下）。
// 标注：GP 生殖孔；SV 储精囊；VI 卵黄腺；UT 子宫；VD 输精管；
// VA 阴道；OV 卵巢；OT 卵模；GI 肠支；MG 梅氏腺；TE 精巢；IN 肠。
// =====================================================================
#set page(width: 14cm, height: 14.259cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 825
#let u = 14cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.4pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.4pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
// 标注箭头（黑线 + 实心三角）
#let ann(pts, tx, ty) = {
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0)) / 1rad
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 2.4pt + rgb("#1e1e1e"))
  let hl = 16
  draw.line(
    P(b.at(0), b.at(1)),
    P(b.at(0) - calc.cos(ang * 1deg) * hl - calc.sin(ang * 1deg) * hl * 0.5, b.at(1) - calc.sin(ang * 1deg) * hl + calc.cos(ang * 1deg) * hl * 0.5),
    P(b.at(0) - calc.cos(ang * 1deg) * hl + calc.sin(ang * 1deg) * hl * 0.5, b.at(1) - calc.sin(ang * 1deg) * hl - calc.cos(ang * 1deg) * hl * 0.5),
    close: true, fill: rgb("#1e1e1e"), stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -14.259cm), fill: white, stroke: none)

  // ===================== 1. 体壁与体形轮廓 =====================
  // 虫体（桶形，顶、底平截；浅米色渐变）
  let body = ((68, 18), (740, 18), (744, 80), (750, 200), (754, 400), (750, 600), (744, 720), (740, 760), (68, 760), (64, 720), (58, 600), (54, 400), (58, 200), (64, 80))
  blob(body, fill: rgb("#fbf6e2"), stroke: 2.2pt + rgb("#2e2e2e"))
  // 内侧浅晕（体腔）
  blob(((150, 40), (660, 40), (680, 200), (686, 400), (680, 600), (660, 740), (150, 740), (130, 600), (124, 400), (130, 200)), fill: rgb("#f6efd4"), stroke: none)

  // 两侧体壁分层：卵黄腺带（黄褐 + 黑点）与肠支（灰色细管）
  for side in (-1, 1) {
    let sx = if side == -1 { 0 } else { 810 }
    let mx(x) = if side == -1 { x } else { 810 - x }
    // 卵黄腺带（外）
    let vit = ((mx(68), 18), (mx(112), 18), (mx(118), 200), (mx(120), 400), (mx(116), 600), (mx(108), 760), (mx(66), 760), (mx(62), 720), (mx(56), 600), (mx(52), 400), (mx(56), 200), (mx(62), 80))
    // 用四边带绘制
    draw.line(
      P(mx(64), 18), P(mx(108), 18), P(mx(116), 200), P(mx(120), 400), P(mx(116), 600), P(mx(106), 760),
      P(mx(68), 760), P(mx(62), 720), P(mx(56), 600), P(mx(52), 400), P(mx(56), 200), P(mx(62), 80),
      close: true, fill: rgb("#e8dcb8"), stroke: 1.4pt + rgb("#3e3a2e"))
    // 卵黄腺颗粒（深灰小圆，成簇分布）
    for k in range(9) {
      let yy = 70 + k * 78
      for j in range(5) {
        let xx = mx(72 + j * 8 + calc.rem(k * 7, 12))
        circ(xx, yy + calc.rem(j * 11 + k * 5, 16), 4.4, fill: rgb("#4e4e4a"))
      }
      for j in range(5) {
        let xx = mx(74 + j * 7 + calc.rem(k * 5, 10))
        circ(xx, yy + 34 + calc.rem(j * 9 + k * 7, 14), 4.4, fill: rgb("#4e4e4a"))
      }
    }
    // 肠支（内，灰色带横纹的细长管）
    let intest = ((mx(128), 18), (mx(158), 18), (mx(166), 200), (mx(170), 400), (mx(166), 600), (mx(160), 760), (mx(132), 760), (mx(122), 600), (mx(118), 400), (mx(122), 200), (mx(126), 80))
    blob(intest, fill: rgb("#c8c4b8"), stroke: 1.8pt + rgb("#3e3e3e"), n: 1)
    for k in range(26) {
      let yy = 40 + k * 28
      draw.line(P(mx(127), yy), P(mx(158), yy + 4), stroke: 1.2pt + rgb("#6e6a60"))
    }
    // 卵黄腺与肠之间的细纵肌线
    curve(((mx(112), 20), (mx(120), 200), (mx(122), 400), (mx(118), 600), (mx(110), 758)), stroke: 1.2pt + rgb("#6e6a60"))
  }

  // ===================== 2. 内部器官 =====================
  // GP：生殖孔（顶部中央小孔）
  ell(400, 34, 14, 8, fill: rgb("#f6f0dc"), stroke: rgb("#3e3e3e"), sw: 2pt)
  circ(400, 34, 3.6, fill: rgb("#3e3e3e"))
  // SV：储精囊（深灰梨形，内含点状精子，顶部与中央）
  blob(((356, 128), (352, 86), (372, 52), (398, 40), (426, 48), (446, 82), (450, 126), (442, 160), (424, 186), (400, 190), (376, 182), (360, 160)), fill: rgb("#6e6e66"), stroke: 2pt + rgb("#2e2e2e"))
  // 储精囊内的浅色折叠与精子点
  blob(((392, 50), (410, 56), (420, 90), (418, 140), (422, 178), (406, 186), (396, 160), (400, 110), (396, 80)), fill: rgb("#d8d0b0"), stroke: none)
  blob(((360, 120), (380, 70), (394, 70), (388, 110), (390, 160), (376, 176), (362, 154)), fill: rgb("#3e3e3a"), stroke: none)
  blob(((432, 70), (450, 100), (450, 140), (436, 176), (424, 170), (436, 130), (434, 96)), fill: rgb("#3e3e3a"), stroke: none)
  for k in range(10) {
    circ(400 + calc.rem(k * 7, 10) - 5, 64 + k * 11, 2.6, fill: rgb("#2e2e2a"))
  }
  // 储精囊下方的射精管（细管向下）
  curve(((404, 190), (408, 260), (406, 340), (404, 420), (410, 480), (438, 520), (470, 548)), stroke: 4pt + rgb("#d8c8a8"))
  curve(((404, 190), (408, 260), (406, 340), (404, 420), (410, 480), (438, 520), (470, 548)), stroke: 1.6pt + rgb("#5e5e5e"))
  // UT：子宫（粉色带，自储精囊左侧向下弯曲至卵模）
  blob(((262, 170), (300, 130), (340, 116), (356, 136), (340, 170), (300, 220), (286, 280), (284, 340), (298, 400), (330, 450), (360, 480), (348, 500), (312, 470), (272, 410), (256, 340), (256, 260)), fill: rgb("#f0c4b0"), stroke: 1.8pt + rgb("#3e3e3e"))
  // 左侧细管（VD，输精管）从精巢向上
  curve(((272, 520), (220, 490), (180, 430), (168, 360), (170, 320)), stroke: 4pt + rgb("#d8c8a8"))
  curve(((272, 520), (220, 490), (180, 430), (168, 360), (170, 320)), stroke: 1.6pt + rgb("#5e5e5e"))
  // TE：精巢（大圆球，粉白，密布深色小点）
  circ(340, 590, 100, fill: rgb("#f2dcd0"), stroke: rgb("#3e3e3e"), sw: 2.2pt)
  for k in range(70) {
    let rr = 88 * calc.sqrt((k + 0.5) / 70)
    let a = k * 2.39996
    circ(340 + calc.cos(a) * rr, 590 + calc.sin(a) * rr * 0.94, 4.2, fill: rgb("#3e3a36"))
  }
  // 精巢上方的小管连接
  curve(((340, 490), (342, 458), (352, 442)), stroke: 5pt + rgb("#ecd0c0"))
  // OV：卵巢（豆形，内含密集白圆细胞 + 1 个黑色大卵）
  blob(((486, 438), (520, 412), (566, 404), (612, 416), (630, 452), (626, 496), (604, 534), (566, 562), (522, 570), (494, 552), (486, 510)), fill: rgb("#f6eee2"), stroke: 1.8pt + rgb("#3e3e3e"))
  for k in range(46) {
    let a = k * 2.39996
    let rr = 62 * calc.sqrt((k + 0.5) / 46)
    let xx = 560 + calc.cos(a) * rr * 0.9
    let yy = 490 + calc.sin(a) * rr * 0.82
    if calc.sqrt((xx - 606) * (xx - 606) + (yy - 494) * (yy - 494)) > 24 {
      circ(xx, yy, 9.4, fill: rgb("#fbf6ec"), stroke: rgb("#3e3e3e"), sw: 1.4pt)
      circ(xx, yy, 3.4, fill: rgb("#8a8a80"))
    }
  }
  circ(606, 494, 19, fill: rgb("#141414"))
  // OT：卵模（圆球，灰米色，周围带放射状小柄与黄色小滴）
  for k in range(16) {
    let a = (k * 22.5 + 8) * 1deg
    let x1 = 490 + calc.cos(a) * 40
    let y1 = 574 + calc.sin(a) * 38
    let x2 = 490 + calc.cos(a) * 62
    let y2 = 574 + calc.sin(a) * 58
    draw.line(P(x1, y1), P(x2, y2), stroke: 2.6pt + rgb("#5e5e50"))
    circ(x2, y2, 7, fill: rgb("#e8c84a"), stroke: rgb("#5e5e50"), sw: 1.4pt)
  }
  circ(490, 574, 42, fill: rgb("#d8d0b8"), stroke: rgb("#3e3e3e"), sw: 2pt)
  circ(490, 574, 30, fill: rgb("#c8c0a4"), stroke: rgb("#6e6e5e"), sw: 1.2pt)
  // MG：梅氏腺（卵模下方小圆，带黄缘）
  circ(470, 622, 20, fill: rgb("#d8d8b8"), stroke: rgb("#8a8a4a"), sw: 3.4pt)
  circ(470, 622, 10, fill: rgb("#bcbc90"), stroke: rgb("#5e5e3e"), sw: 1.2pt)
  // 卵巢到卵模的短连接管
  curve(((504, 548), (496, 558), (490, 562)), stroke: 4pt + rgb("#f6eee2"))
  // GI：自卵模/卵巢向右延伸的细管（走向右侧肠支）
  curve(((600, 590), (640, 596), (670, 590), (700, 560), (716, 520)), stroke: 4pt + rgb("#ecd8b8"))
  curve(((600, 590), (640, 596), (670, 590), (700, 560), (716, 520)), stroke: 1.6pt + rgb("#5e5e5e"))

  // VA：左右两条阴道（白色漏斗状管，自侧壁伸入）
  blob(((100, 432), (132, 446), (176, 480), (240, 530), (284, 558), (272, 580), (220, 550), (160, 502), (112, 464), (92, 448)), fill: rgb("#ecece0"), stroke: 1.8pt + rgb("#3e3e3e"))
  blob(((720, 452), (688, 462), (640, 494), (590, 530), (540, 554), (548, 576), (600, 552), (660, 512), (710, 478), (730, 464)), fill: rgb("#ecece0"), stroke: 1.8pt + rgb("#3e3e3e"))
  // 阴道外口（侧壁上的小孔）
  ell(100, 446, 7, 14, fill: rgb("#2e2e2e"))
  ell(720, 462, 7, 14, fill: rgb("#2e2e2e"))

  // ===================== 3. 标注与引线 =====================
  // 左列
  T(56, 78, [VI], size: 10.5pt, bold: true, anchor: "east")
  ann(((100, 78), (146, 70)), 0, 0)
  T(74, 264, [UT], size: 10.5pt, bold: true, anchor: "east")
  ann(((108, 264), (214, 300), (268, 310)), 0, 0)
  T(62, 356, [VD], size: 10.5pt, bold: true, anchor: "east")
  ann(((100, 356), (130, 348), (156, 340)), 0, 0)
  T(28, 408, [VA], size: 10.5pt, bold: true, anchor: "east")
  ann(((62, 410), (86, 428), (96, 440)), 0, 0)
  // 底部
  T(216, 790, [IN], size: 10.5pt, bold: true)
  ann(((222, 768), (228, 742), (230, 716)), 0, 0)
  T(356, 790, [TE], size: 10.5pt, bold: true)
  ann(((352, 768), (350, 700), (350, 664)), 0, 0)
  T(476, 790, [MG], size: 10.5pt, bold: true)
  ann(((476, 768), (472, 664), (470, 648)), 0, 0)
  T(578, 790, [IN], size: 10.5pt, bold: true)
  ann(((574, 768), (566, 742), (560, 720)), 0, 0)
  // 右列
  T(700, 46, [GP], size: 10.5pt, bold: true, anchor: "west")
  ann(((696, 46), (520, 42), (420, 36)), 0, 0)
  T(742, 98, [VI], size: 11pt, bold: true)
  ann(((736, 98), (690, 92), (662, 88)), 0, 0)
  T(732, 184, [SV], size: 11pt, bold: true)
  ann(((720, 184), (520, 182), (452, 176)), 0, 0)
  T(762, 350, [OV], size: 11pt, bold: true)
  ann(((738, 350), (660, 380), (600, 430)), 0, 0)
  T(762, 410, [VA], size: 11pt, bold: true)
  ann(((740, 412), (712, 440), (700, 456)), 0, 0)
  T(760, 520, [OT], size: 11pt, bold: true)
  ann(((736, 520), (600, 568), (538, 574)), 0, 0)
  T(752, 586, [GI], size: 11pt, bold: true)
  ann(((730, 586), (680, 596), (644, 594)), 0, 0)
})
