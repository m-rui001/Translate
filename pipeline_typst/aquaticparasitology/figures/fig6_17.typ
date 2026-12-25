// ── 图 6.17 介形类（Ostracoda）侧面内部解剖：双壳、触角、大颚、小颚、胸足 1–3、
// 尾叉、卵、闭壳肌痕、眼。原图 1500×1117；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 11.397cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1117
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -10.797cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 8) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2e1e") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2e1e", th: 1.0pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let lead(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.6pt))
    draw.circle(P(x2, y2), radius: 5 * u, fill: black, stroke: none)
  }
  // 分节附肢：沿给定关节点画粗胶囊
  let limb(pts, w: 22, col: "#e0c48c", edge: "#3a2e1e") = {
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i); let b = pts.at(i + 1)
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(edge), thickness: (w * 0.33) * 1pt + 3pt))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(col), thickness: (w * 0.33) * 1pt))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C("#f4e4b880"), thickness: (w * 0.33) * 0.3pt))
      draw.circle(P(a.at(0), a.at(1)), radius: (w * 0.40) * u, fill: C(col), stroke: (paint: C(edge), thickness: 0.8pt))
    }
  }
  // 刚毛束
  let brush(x, y, dx, dy, n: 6, len: 50, spread: 26, th: 1.6pt, col: "#3a2e1e") = {
    for j in range(0, n) {
      let ang = (-spread + j * (2 * spread / (n - 1))) * 1deg
      let ex = x + dx + len * calc.sin(ang); let ey = y + dy + len * calc.cos(ang)
      curve(((x, y), ((x + ex) / 2 - 4 * calc.sin(ang), (y + ey) / 2), (ex, ey)), th: th, col: col, n: 6)
    }
  }
  let tan = rgb("#d8bc84"); let tanL = rgb("#ecd4a0"); let tanD = rgb("#8a6a3a"); let edge = rgb("#3a2c18")

  // ══════════════ 双壳（半透明，外层绿灰、内缘黄褐）══════════════
  {
    // 外壳
    let outer = ((86, 560), (110, 450), (170, 370), (270, 325), (420, 300), (600, 290), (800, 286), (1000, 290), (1180, 305), (1320, 340), (1410, 420), (1442, 520), (1440, 620), (1408, 720), (1330, 800), (1210, 840), (1050, 855), (850, 862), (650, 865), (470, 855), (320, 830), (210, 780), (135, 700), (96, 630))
    blob(outer, rgb("#b8c8bc"), rgb("#3a3c34"), 2.2pt, n: 12)
    // 外壳边缘渐变带（内层黄褐）
    let inner = ((112, 565), (132, 470), (186, 398), (285, 356), (430, 330), (610, 320), (800, 315), (1000, 318), (1175, 332), (1300, 362), (1382, 432), (1412, 525), (1410, 615), (1382, 706), (1310, 778), (1200, 814), (1045, 828), (850, 836), (650, 838), (475, 830), (335, 808), (235, 762), (165, 690), (122, 622))
    blob(inner, rgb("#d6caa0"), rgb("#8a7c56"), 1.4pt, n: 12)
    // 半透明内腔（淡黄）
    let cavity = ((140, 565), (160, 485), (208, 425), (300, 388), (440, 365), (620, 355), (800, 350), (1000, 352), (1168, 366), (1278, 394), (1350, 456), (1376, 536), (1376, 612), (1350, 690), (1284, 750), (1180, 784), (1040, 798), (850, 806), (655, 808), (485, 800), (350, 780), (255, 738), (190, 676), (152, 615))
    blob(cavity, rgb("#e8d8ac"), rgb("#e8d8ac00"), 0.2pt, n: 12)
  }

  // ══════════════ 卵（后上方 6 枚大卵，重叠）══════════════
  {
    let egg(cx, cy, r, fill: rgb("#e8e0a8")) = {
      draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: (paint: rgb("#6a6238"), thickness: 2.0pt))
      draw.circle(P(cx - r * 0.25, cy - r * 0.25), radius: r * 0.55 * u, fill: rgb("#f2ecc088"), stroke: none)
      draw.circle(P(cx + r * 0.2, cy + r * 0.15), radius: r * 0.16 * u, fill: rgb("#d8c878"), stroke: none)
    }
    egg(1050, 415, 92)
    egg(1222, 462, 82)
    egg(1332, 548, 68)
    egg(1140, 585, 84)
    egg(1265, 655, 66)
    egg(1035, 648, 74)
    egg(1185, 728, 62)
  }

  // ══════════════ 身体（头胸部 + 胸区，淡黄褐色）══════════════
  {
    let body = ((250, 590), (286, 520), (360, 470), (470, 428), (600, 400), (750, 385), (900, 378), (1010, 388), (1080, 420), (1110, 470), (1080, 520), (1010, 550), (930, 575), (850, 610), (790, 660), (770, 710), (790, 760), (750, 790), (690, 790), (620, 772), (540, 760), (450, 745), (370, 720), (300, 670), (262, 630))
    blob(body, rgb("#dcc086"), rgb("#5a4424"), 1.8pt, n: 10)
    // 身体高光/阴影
    blob(((330, 560), (400, 490), (520, 440), (700, 405), (880, 390), (1000, 400), (1020, 450), (940, 500), (800, 530), (680, 580), (580, 660), (480, 690), (380, 650)), rgb("#eed8a0"), rgb("#eed8a000"), 0.2pt, n: 10)
    // 内部性腺/消化道轮廓线（虚线）
    curve(((480, 560), (560, 520), (680, 490), (820, 470), (960, 480)), th: 1.4pt, col: "#8a6a3a")
    for j in range(0, 7) { draw.circle(P(540 + j * 30, 500 - j * 4), radius: 7 * u, fill: rgb("#c8a868"), stroke: (paint: rgb("#7a5a2a"), thickness: 0.8pt)) }
  }

  // ══════════════ 头部附肢（左侧）：A1、A2、大颚、小颚 ══════════════
  {
    // 第一触角 A1（向左下弯，3 大节 + 端部刚毛束）
    limb(((220, 490), (196, 560), (166, 630), (140, 700)), w: 56)
    brush(140, 700, -30, 80, n: 7, len: 60, spread: 30)
    // 第二触角 A2（粗大，向下，末节具长刚毛）
    limb(((226, 620), (242, 700), (246, 770)), w: 60)
    brush(246, 770, -10, 30, n: 8, len: 80, spread: 34)
    // 大颚 Mandible（中部小附肢，端部具齿与刚毛）
    blob(((300, 600), (336, 582), (372, 600), (378, 636), (354, 666), (318, 660), (296, 634)), rgb("#e0c48c"), edge, 1.6pt)
    for j in range(0, 4) { line(356 + j * 4, 640, 378 + j * 4, 660, th: 2.0pt, col: edge) }
    brush(320, 660, -8, 30, n: 5, len: 44, spread: 24, th: 1.4pt)
    // 小颚 Maxilla（叶片状，具内侧齿与长刚毛）
    blob(((372, 664), (410, 640), (454, 652), (468, 690), (448, 726), (406, 732), (374, 706)), rgb("#e0c48c"), edge, 1.6pt)
    for j in range(0, 4) { line(396 + j * 8, 684 + j * 5, 380 + j * 8, 702 + j * 5, th: 1.8pt, col: edge) }
    brush(420, 730, 0, 34, n: 9, len: 62, spread: 30, th: 1.5pt)
  }

  // ══════════════ 眼（左上小眼群）与闭壳肌痕（花环状）══════════════
  {
    // 眼：约 16 个小球聚成团
    for (dx, dy) in ((0, 0), (14, 2), (-12, 4), (6, 14), (-8, 16), (16, 18), (-18, 20), (2, 26), (20, 30), (-12, 34), (10, 40), (-4, 46), (24, 14), (-22, 8), (18, 8), (-16, 42)) {
      draw.circle(P(368 + dx, 426 + dy), radius: 7.5 * u, fill: rgb("#2a3a34"), stroke: (paint: rgb("#0e1a14"), thickness: 1.4pt))
      draw.circle(P(368 + dx - 2, 426 + dy - 2), radius: 2.6 * u, fill: rgb("#6a8a7a"), stroke: none)
    }
    // 闭壳肌痕：8 个花瓣围成的花环
    let mx = 572; let my = 498
    for j in range(0, 8) {
      let a = (j * 45 - 90) * 1deg
      let px = mx + 27 * calc.cos(a); let py = my + 27 * calc.sin(a)
      let pet = ()
      for k in range(0, 14) {
        let t = k / 14 * 6.2832
        let lx = 11 * calc.cos(t); let ly = 20 * calc.sin(t)
        pet.push((px + lx * calc.cos(a) - ly * calc.sin(a), py + lx * calc.sin(a) + ly * calc.cos(a)))
      }
      blob(pet, rgb("#d8bc84"), rgb("#3a2c18"), 1.5pt, n: 6)
    }
    draw.circle(P(mx, my), radius: 8 * u, fill: rgb("#c8a868"), stroke: (paint: rgb("#3a2c18"), thickness: 1.4pt))
  }

  // ══════════════ 胸足 1、2、3（自前向后，分节、末端弯爪与刚毛）══════════════
  {
    // 胸足 1（体中部下方，向下弯）
    limb(((640, 700), (664, 760), (700, 800), (742, 812)), w: 34)
    curve(((742, 812), (772, 808), (790, 836), (778, 862)), th: 7pt, col: edge, n: 8)
    curve(((742, 812), (772, 808), (790, 836), (778, 862)), th: 4pt, col: tan, n: 8)
    brush(700, 806, -6, 34, n: 5, len: 36, spread: 26, th: 1.3pt)

    // 胸足 2（中段，较大，向下后）
    limb(((802, 690), (836, 752), (884, 790), (920, 830)), w: 38)
    curve(((920, 830), (944, 850), (940, 890), (920, 912)), th: 8pt, col: edge, n: 8)
    curve(((920, 830), (944, 850), (940, 890), (920, 912)), th: 4.6pt, col: tan, n: 8)
    brush(880, 792, 4, 34, n: 6, len: 44, spread: 28, th: 1.4pt)

    // 胸足 3（后段，粗壮，伸向右后方，末端长刚毛束与弯爪）
    limb(((982, 640), (1030, 660), (1080, 644), (1128, 668)), w: 40)
    curve(((1128, 668), (1170, 680), (1200, 706), (1216, 740)), th: 8pt, col: edge, n: 8)
    curve(((1128, 668), (1170, 680), (1200, 706), (1216, 740)), th: 4.6pt, col: tan, n: 8)
    brush(1132, 668, 8, 40, n: 7, len: 70, spread: 26, th: 1.5pt)
    // 后方背侧的小片（第五胸足/生殖叶）
    blob(((1090, 600), (1130, 586), (1176, 594), (1206, 618), (1190, 642), (1140, 648), (1100, 632)), rgb("#e0c48c"), edge, 1.6pt)

    // 尾叉（Furca）：两根细长弯曲的尾棘，自后缘向下方伸出
    curve(((1168, 628), (1210, 668), (1244, 730), (1262, 802), (1268, 846)), th: 8pt, col: edge, n: 10)
    curve(((1168, 628), (1210, 668), (1244, 730), (1262, 802), (1268, 846)), th: 4.6pt, col: "#e0c48c", n: 10)
    curve(((1186, 608), (1240, 640), (1288, 692), (1322, 760), (1338, 812)), th: 8pt, col: edge, n: 10)
    curve(((1186, 608), (1240, 640), (1288, 692), (1322, 760), (1338, 812)), th: 4.6pt, col: "#e0c48c", n: 10)
    // 尾叉上的细刚毛
    for j in range(0, 8) {
      let t = 0.25 + j * 0.09
      let px = 1168 + 100 * t + 18 * calc.sin(t * 5); let py = 628 + 72 * t + 120 * t * t
      line(px, py, px + 16, py + 8, th: 1.4pt, col: edge)
    }
  }

  // ══════════════ 标注与方向文字 ══════════════
  {
  T(742, 40, [背面], size: 16pt, weight: "bold")
  T(742, 1076, [腹面], size: 16pt, weight: "bold")
  T(36, 548, [前端], size: 15pt, weight: "bold", ang: -90deg)
  T(1466, 548, [后端], size: 14pt, weight: "bold", ang: -90deg)

    T(250, 180, [眼], size: 13pt)
    lead(300, 196, 364, 420)
  T(432, 155, [闭壳肌痕], size: 13pt)
    lead(520, 186, 572, 470)
  T(990, 147, [第 3 胸足], size: 13pt)
    lead(1010, 180, 966, 676)
    T(1262, 150, [卵], size: 13pt)
    lead(1270, 172, 1205, 475)
  T(12, 326, [第一触角（A1）], size: 13pt, anchor: "start")
  lead(340, 342, 204, 480)
  T(12, 846, [第二触角（A2）], size: 13pt, anchor: "start")
  lead(340, 828, 240, 706)
    T(214, 960, [大颚], size: 13pt)
    lead(330, 938, 348, 672)
    T(350, 922, [小颚], size: 13pt)
    lead(420, 906, 430, 730)
  T(590, 939, [第 1 胸足], size: 13pt)
    lead(646, 902, 694, 790)
  T(810, 964, [第 2 胸足], size: 13pt)
    lead(824, 922, 868, 786)
    T(1370, 862, [尾叉], size: 13pt, anchor: "start")
    lead(1362, 860, 1262, 776)
  }
})
