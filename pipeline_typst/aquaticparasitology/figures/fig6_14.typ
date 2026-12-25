// ── 图 6.14 缩头鱼虱（Cymothoidae，等足类）生活史：1 卵/胚胎（青色圆圈放大）、
// 2 自由游泳幼体（manca）、3–4 幼体、5 雄成体、6 雄体、7 雌雄成体对（红圈），
// 中央为宿主鱼（金头鲷）及其体表附着部位。原图 1250×1103；坐标沿用原图像素。
#set page(width: 15.1cm, height: 13.395cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1103
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.795cm), fill: white, stroke: none)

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
  let blob(pts, fill, sc, th, n: 10) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2e1e") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2e1e", th: 1.0pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let arrow(pts, col, th: 8pt, scale: 1.7, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#e86a64"); let bluec = rgb("#3a5a8a")

  // ══════════════ 等足类（背面观，7 节 + 尾节，7 对足）══════════════
  let isopod(cx, cy, deg, s, col, colD, eyeC: "#3a2e1e", legMode: 0, tailFan: 1.0, spots: true) = {
    let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, deg)
    // 7 对步足（先画在体下）
    let wy = (-82, -62, -40, -18, 5, 28, 50)
    for k in range(0, 7) {
      for sgn in (-1, 1) {
        let w = (40 + (if k < 3 { k * 5 } else { 15 - (k - 3) * 4 })) * 1.0
        let y0 = wy.at(k)
        let p0 = pt(sgn * (w * 0.72), y0)
        let p1 = pt(sgn * (w + 14), y0 + 2)
        let p2 = pt(sgn * (w + 24), y0 + 12)
        let p3 = pt(sgn * (w + 28), y0 + 26)
        for (a, b, ww) in ((p0, p1, 8.5pt * s), (p1, p2, 7.0pt * s), (p2, p3, 5.4pt * s)) {
          draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(colD), thickness: ww + 2.2pt * s))
          draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(col), thickness: ww))
        }
        // 末端爪
        let q = pt(sgn * (w + 34), y0 + 36)
        curve((p3, q), th: 5pt * s, col: colD, n: 5)
        curve((p3, q), th: 2.8pt * s, col: col, n: 5)
      }
    }
    // 尾节（pleotelson）与尾肢（扁平桨叶）
    let t0 = pt(-36, 62); let t1 = pt(0, 92); let t2 = pt(36, 62)
    blob((pt(-38, 56), pt(-24, 80), pt(0, 100), pt(24, 80), pt(38, 56), pt(0, 62)), rgb("#c8b490"), colD, 1.6pt * s, n: 8)
    for sgn in (-1, 1) {
      let u0 = pt(sgn * 30, 74); let u1 = pt(sgn * (52 * tailFan + 14), 102); let u2 = pt(sgn * (30 * tailFan + 6), 122)
      blob((u0, pt(sgn * (48 * tailFan + 18), 84), u1, u2, pt(sgn * 22, 98)), rgb("#a89474"), colD, 1.5pt * s, n: 6)
    }
    // 体节（7 节，自前向后叠瓦状；每节为横向圆角甲板）
    let segs = ((-92, 50, 22), (-74, 62, 26), (-52, 72, 28), (-28, 76, 28), (-2, 74, 27), (24, 68, 25), (48, 58, 23))
    for k in range(0, 7) {
      let cy0 = segs.at(k).at(0); let hw = segs.at(k).at(1); let hh = segs.at(k).at(2)
      let pts = ()
      for i in range(0, 20) {
        let a = i / 20 * 6.2832
        let lx = hw * calc.cos(a) * (1 + 0.06 * calc.sin(a * 0.0))
        let ly = hh * calc.sin(a)
        pts.push(pt(lx, cy0 + ly))
      }
      blob(pts, col, colD, 1.9pt * s, n: 8)
      // 甲板表面细点与高光
      if spots {
        for j in range(0, 8) { draw.circle(P(pt(-hw * 0.5 + j * hw * 0.14, cy0 - 6 + calc.rem(j * 5, 12)) .at(0), pt(-hw * 0.5 + j * hw * 0.14, cy0 - 6 + calc.rem(j * 5, 12)).at(1)), radius: 1.8 * s * u, fill: C(colD), stroke: none) }
      }
      let hl = pt(-hw * 0.45, cy0 - hh * 0.35)
      let hl2 = pt(hw * 0.2, cy0 - hh * 0.45)
      draw.line(P(hl.at(0), hl.at(1)), P(hl2.at(0), hl2.at(1)), stroke: (paint: C("#f4e8cc90"), thickness: 2.6pt * s))
    }
    // 头（前端椭圆）+ 复眼 + 触角
    let hc = pt(0, -104)
    draw.circle(P(hc.at(0), hc.at(1)), radius: (34 * s * u, 22 * s * u), fill: C(col), stroke: (paint: C(colD), thickness: 1.9pt * s))
    for sgn in (-1, 1) {
      let e = pt(sgn * 22, -108)
      draw.circle(P(e.at(0), e.at(1)), radius: 7.5 * s * u, fill: C(eyeC), stroke: (paint: C("#1a1410"), thickness: 0.8pt))
      if eyeC != "#3a2e1e" { draw.circle(P(e.at(0) - 2 * s, e.at(1) - 2 * s), radius: 2.6 * s * u, fill: C("#b0b0a8"), stroke: none) }
      // 触角
      let a0 = pt(sgn * 26, -116); let a1 = pt(sgn * 44, -134); let a2 = pt(sgn * 66, -140)
      curve((a0, a1, a2), th: 3.6pt * s, col: colD, n: 6)
      curve((a0, a1, a2), th: 2.0pt * s, col: col, n: 6)
    }
  }

  // ══════════════ 宿主鱼（金头鲷，中央）══════════════
  {
    let finC = rgb("#a4aeb8"); let finD = rgb("#2e343c"); let finL = rgb("#d0d6dc")
    // 尾鳍（右侧叉形，扇形）
    let tailTop = ((930, 570), (960, 540), (1000, 490), (1050, 445), (1090, 425), (1104, 450), (1092, 490), (1086, 540), (1080, 580))
    let tailBot = ((1080, 610), (1088, 650), (1082, 680), (1058, 682), (1020, 662), (985, 636), (950, 618), (930, 606))
    blob(tailTop + tailBot, finC, finD, 1.4pt, n: 5)
    for j in range(0, 16) {
      let t = j / 15
      let yy = 440 + t * 240
      curve(((942, 590 + (t - 0.5) * 20), (1010, 540 + (t - 0.5) * 180), (1088, 430 + t * 250)), th: 0.9pt, col: "#3a4048", n: 6)
    }
    // 背鳍（多棘，沿背缘）
    let dp = ()
    for j in range(0, 17) {
      let bx = 405 + j * 29
      let by = 512 - j * 4.6
      dp.push((bx, by))
    }
    for j in range(0, 17) {
      let bx = 405 + j * 29
      let by = 512 - j * 4.6
      dp.push((bx + 6, by - 74 - 24 * calc.sin(j / 16 * 3.14)))
      dp.push((bx + 14, by - 68 - 24 * calc.sin(j / 16 * 3.14)))
    }
    dp.push((890, 480)); dp.push((850, 500)); dp.push((760, 492)); dp.push((650, 498)); dp.push((520, 512))
    draw.line(..dp.map(p => P(p.at(0), p.at(1))), close: true, fill: finC, stroke: (paint: finD, thickness: 1.4pt))
    for j in range(0, 17) {
      let bx = 410 + j * 29
      let by = 510 - j * 4.6
      line(bx, by, bx + 9, by - 68 - 24 * calc.sin(j / 16 * 3.14), th: 1.5pt, col: "#3a4048")
    }
    // 臀鳍（右下方，硬棘 + 软条）
    blob(((700, 800), (730, 848), (770, 880), (820, 888), (880, 872), (885, 820), (840, 790), (780, 792)), finC, finD, 1.3pt)
    for j in range(0, 8) { line(720 + j * 22, 808 - j * 2, 746 + j * 22, 872 - j * 4, th: 1.0pt, col: "#3a4048") }
    // 腹鳍
    blob(((470, 795), (506, 828), (526, 858), (500, 850), (478, 822)), finC, finD, 1.2pt)
    // 躯干（银灰，侧扁卵圆）
    let body = ((188, 740), (200, 690), (232, 630), (288, 570), (360, 522), (450, 482), (560, 456), (680, 442), (790, 450), (870, 484), (930, 540), (948, 596), (944, 640), (910, 690), (860, 738), (790, 780), (700, 808), (600, 822), (500, 816), (410, 798), (330, 778), (262, 762), (212, 752))
    blob(body, rgb("#ccd2d8"), finD, 1.8pt)
    // 背部深灰蓝、腹部银白
    blob(((200, 690), (232, 630), (360, 522), (560, 456), (790, 450), (930, 540), (930, 590), (840, 552), (700, 520), (560, 530), (430, 570), (330, 630), (260, 700)), rgb("#98a4b0"), rgb("#98a4b000"), 0.2pt)
    blob(((250, 748), (340, 770), (480, 800), (650, 808), (800, 770), (880, 710), (880, 680), (790, 750), (650, 780), (480, 778), (350, 760)), rgb("#e0e4e8"), rgb("#e0e4e800"), 0.2pt)
    // 鳃盖弧线
    curve(((330, 600), (352, 660), (344, 726), (290, 760)), th: 2.2pt, col: "#2e343c")
    curve(((312, 604), (332, 662), (324, 716), (282, 744)), th: 1.2pt, col: "#5a6470")
    // 眼睛（大，金棕色虹膜 + 黑瞳）
    draw.circle(P(266, 660), radius: 28 * u, fill: rgb("#c8a868"), stroke: (paint: rgb("#2e343c"), thickness: 1.8pt))
    draw.circle(P(268, 660), radius: 18 * u, fill: rgb("#1a1814"), stroke: none)
    draw.circle(P(260, 652), radius: 6 * u, fill: rgb("#f0ece0"), stroke: none)
    curve(((242, 632), (266, 624), (290, 634)), th: 2.2pt, col: "#2e343c")
    // 口（端位，微张）
    curve(((188, 738), (208, 726), (232, 728), (250, 740)), th: 2.4pt, col: "#2e343c")
    curve(((196, 746), (218, 748), (244, 752)), th: 1.4pt, col: "#8a7a64")
    // 胸鳍（长，镰刀状，位于鳃盖后方）
    blob(((480, 640), (530, 612), (600, 590), (652, 590), (652, 620), (600, 648), (540, 670), (490, 672)), rgb("#b0bac4d0"), finD, 1.4pt)
    for j in range(0, 8) { line(488, 646 + j * 2, 640 - j * 4, 596 + j * 6, th: 0.9pt, col: "#3a4048") }
    // 侧线（弧线）
    curve(((360, 620), (470, 590), (640, 570), (800, 575), (930, 610)), th: 1.5pt, col: "#4a545e")
    // 鳞片纹理（成排弧线）
    for r in range(0, 8) {
      for c in range(0, 18) {
        let px = 370 + c * 31 + calc.rem(r, 2) * 12; let py = 590 + r * 24 + 12 * calc.sin((c + r * 2) / 9)
        if px < 920 {
          curve(((px, py), (px + 7, py - 8), (px + 15, py - 9)), th: 1.0pt, col: "#6a7480", n: 4)
        }
      }
    }
    // 尾柄黑斑（金头鲷特征）
    draw.circle(P(928, 604), radius: 15 * u, fill: rgb("#1e2226"), stroke: (paint: rgb("#0e1012"), thickness: 1.0pt))
    // 下颌/口部红圈（寄生部位）与连向 7 号红圈的引线
    draw.circle(P(212, 716), radius: 46 * u, fill: rgb("#e86a6412"), stroke: (paint: redc, thickness: 3.0pt))
    // 圈内附着的雌虫轮廓（淡褐，仅露体一侧）
    blob(((180, 716), (196, 700), (218, 698), (234, 710), (232, 728), (212, 738), (190, 734)), rgb("#d8c4a0"), rgb("#5a4a34"), 1.2pt)
    for j in range(0, 4) { curve(((190 + j * 10, 704), (194 + j * 10, 716), (190 + j * 10, 730)), th: 0.9pt, col: "#8a7454", n: 5) }
    // 红圈 → 7 号圈
    draw.line(P(196, 674), P(306, 424), stroke: (paint: redc, thickness: 2.8pt))
    // 腹部蓝圈（雄虫附着）与连向 5 号蓝圈的引线
    draw.circle(P(392, 718), radius: 48 * u, fill: rgb("#3a5a8a12"), stroke: (paint: bluec, thickness: 3.0pt))
    isopod(392, 720, -62, 0.34, rgb("#c8b490"), rgb("#4a3e2c"), legMode: 1, tailFan: 0.6)
    draw.line(P(368, 754), P(252, 878), stroke: (paint: bluec, thickness: 2.8pt))
  }

  // ══════════════ 1 幼体（右上，透明，附胚胎放大青绿圆）══════════════
  {
    T(840, 26, [1], size: 19pt, weight: "bold")
    isopod(920, 250, 4, 1.24, rgb("#d8c49c"), rgb("#7a6440"), eyeC: "#3a2e1e", tailFan: 1.2)
    // 体中央青色小圈（显示育儿囊内胚胎位置）与引向放大圆的青绿线
    draw.circle(P(900, 296), radius: 30 * u, fill: none, stroke: (paint: teal, thickness: 2.8pt))
    draw.line(P(930, 292), P(1042, 282), stroke: (paint: teal, thickness: 2.8pt))
    draw.circle(P(1142, 282), radius: 106 * u, fill: rgb("#f4fbfa"), stroke: (paint: teal, thickness: 3.4pt))
    // 胚胎（灰色卵圆，中央乳白，边缘暗）
    blob(((1142, 190), (1198, 206), (1232, 250), (1234, 300), (1210, 344), (1166, 370), (1120, 356), (1086, 316), (1078, 266), (1098, 218)), rgb("#3a3e40"), rgb("#1e2224"), 1.8pt)
    blob(((1142, 206), (1188, 220), (1214, 258), (1214, 300), (1192, 334), (1158, 352), (1122, 340), (1098, 306), (1092, 266), (1110, 228)), rgb("#8a9298"), rgb("#8a929880"), 0.6pt)
    blob(((1142, 240), (1172, 250), (1184, 280), (1176, 308), (1152, 324), (1128, 314), (1116, 288), (1120, 260)), rgb("#e8ecec"), rgb("#e8ecec00"), 0.2pt)
    draw.circle(P(1142, 282), radius: 22 * u, fill: rgb("#f4f6f6"), stroke: none)
    // 1 → 2 青色箭头
    arrow(((1142, 430), (1184, 480), (1202, 524), (1196, 566)), teal, th: 9pt, scale: 1.7)
  }

  // ══════════════ 2 自由游泳幼体（右中，灰色半透明）══════════════
  {
    T(1142, 620, [2], size: 19pt, weight: "bold")
    isopod(1146, 752, 14, 0.72, rgb("#8a8e8c"), rgb("#2e3230"), eyeC: "#1a1c1c", tailFan: 0.7, spots: false)
    // 半透明体内的白斑（卵黄/内脏）
    draw.circle(P(1156, 742), radius: (22 * u, 32 * u), fill: rgb("#e8ecdc"), stroke: rgb("#b0b8a8"), thickness: 1.0pt)
    // 2 → 3 青色箭头
    arrow(((1132, 886), (1076, 926), (1016, 936), (966, 936)), teal, th: 9pt, scale: 1.7)
  }

  // ══════════════ 3 幼体（右下，细长）══════════════
  {
    T(856, 858, [3], size: 19pt, weight: "bold")
    isopod(920, 992, 0, 0.62, rgb("#d8b884"), rgb("#7a5a30"), tailFan: 0.55)
    // 3 → 4 青色箭头
    arrow(((870, 1042), (810, 1066), (750, 1070), (700, 1066)), teal, th: 9pt, scale: 1.7)
  }

  // ══════════════ 4 幼体（中下，较大，附肢发达）══════════════
  {
    T(500, 925, [4], size: 19pt, weight: "bold")
    isopod(584, 992, 0, 0.78, rgb("#d8bc90"), rgb("#7a6038"), tailFan: 1.0)
    // 4 → 5 红色粗箭头（向左）
    arrow(((520, 1016), (450, 1024), (380, 1022), (318, 1014)), redc, th: 10pt, scale: 1.8)
  }

  // ══════════════ 5 雄成体（左下蓝圈，灰色，附于鱼体）══════════════
  {
    T(45, 745, [5], size: 19pt, weight: "bold")
    draw.circle(P(126, 950), radius: 158 * u, fill: rgb("#f6f8fa"), stroke: (paint: bluec, thickness: 3.6pt))
    isopod(126, 950, -34, 0.98, rgb("#9a9c98"), rgb("#3a3c38"), eyeC: "#1a1c1a", tailFan: 1.0)
    // 体表细点阴影
    for j in range(0, 26) { draw.circle(P(60 + calc.rem(j * 17, 130), 890 + calc.rem(j * 23, 120)), radius: 2.4 * u, fill: rgb("#5a5c58"), stroke: none) }
  }

  // ══════════════ 6 雄成体（左中，褐色，来自 7 号圈）══════════════
  {
    T(18, 366, [6], size: 19pt, weight: "bold")
    isopod(104, 448, 24, 0.90, rgb("#d8bc90"), rgb("#7a6038"), tailFan: 0.7)
    T(176, 456, [♂], size: 20pt)
    // 6 → 7 青色箭头（向上）
    arrow(((92, 372), (96, 330), (104, 286), (122, 244)), teal, th: 9pt, scale: 1.7)
  }

  // ══════════════ 7 雌雄成体（左上红圈：雌大、雄小）══════════════
  {
    T(196, 54, [7], size: 19pt, weight: "bold")
    draw.circle(P(392, 204), radius: 216 * u, fill: rgb("#fbf8f6"), stroke: (paint: redc, thickness: 3.8pt))
    // 雄虫（小，左）
    isopod(252, 300, 12, 0.70, rgb("#d8bc90"), rgb("#7a6038"), tailFan: 0.7)
    T(286, 156, [♂], size: 20pt)
    // 雌虫（大，右）
    isopod(454, 238, 0, 1.12, rgb("#d8c098"), rgb("#7a6440"), tailFan: 1.25)
    T(546, 136, [♀], size: 20pt)
    // 7 号圈 → 鱼口部红圈的红色引线已由鱼体部分绘制
  }

  // ══════════════ 其余流程箭头 ══════════════
  // 6/5 上方：5/6 → 7（向上，左侧）
  arrow(((64, 544), (72, 492), (84, 444), (102, 404)), teal, th: 8pt, scale: 1.6)
  // 顶部左侧：7 → 6? 红圈左侧向上
  arrow(((76, 300), (104, 248), (140, 196), (176, 150)), teal, th: 9pt, scale: 1.7)
})
