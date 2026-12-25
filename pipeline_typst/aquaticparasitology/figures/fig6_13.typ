// ── 图 6.13 端足类（Hyperiidea 型）整体解剖：胸足、育卵板、游泳足、尾肢及口器
// 与胸足分节放大。原图 1670×1417；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 12.903cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1417
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.303cm), fill: white, stroke: none)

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
  let lead(x1, y1, x2, y2, th: 1.5pt) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: th))
    draw.circle(P(x2, y2), radius: 4.5 * u, fill: black, stroke: none)
  }
  // 刚毛（细线）
  let seta(x, y, dx, dy, th: 0.9pt, col: "#3a2e1e") = line(x, y, x + dx, y + dy, th: th, col: col)

  let tan = rgb("#d8c8a8"); let tanL = rgb("#eee0c8"); let tanD = rgb("#b8a484"); let edge = rgb("#3a2e1e")
  let plateC = rgb("#d2c0a0"); let plateD = rgb("#9a8464")

  // ══════════════ 中央虫体（躯干）══════════════
  {
    // 体轮廓（卵形，上部宽、腹末渐窄）
    let body = ((760, 178), (820, 150), (880, 142), (940, 160), (1000, 200), (1034, 250), (1046, 320), (1036, 410), (1010, 490), (992, 580), (986, 680), (976, 780), (958, 880), (930, 960), (890, 1040), (850, 1110), (806, 1176), (766, 1224), (730, 1228), (692, 1204), (654, 1140), (620, 1060), (592, 960), (566, 850), (552, 740), (560, 630), (586, 530), (626, 440), (680, 360), (720, 280), (742, 210))
    blob(body, tan, edge, 2.0pt, n: 12)
    // 体表明暗：中央稍亮、两侧较暗
    blob(((800, 200), (880, 180), (950, 220), (980, 320), (970, 480), (940, 640), (900, 800), (840, 920), (780, 960), (720, 900), (660, 760), (620, 580), (620, 420), (680, 300)), rgb("#e8d8b8"), rgb("#e8d8b800"), 0.2pt)
    for j in range(0, 8) {
      draw.circle(P(650 + j * 6, 860 - j * 60), radius: (24 * u, 36 * u), fill: rgb("#8a7a5a20"), stroke: none)
    }
    // 体节分界横弧（胸节）
    for yy in (530, 640, 750, 860, 960, 1060) {
      curve(((572 + (yy - 530) * 0.03, yy), (700, yy + 22), (830, yy + 14), (982 - (yy - 530) * 0.03, yy - 6)), th: 1.3pt, col: "#6a5a3e")
    }
  }

  // ══════════════ 左侧 7 条胸足（Pereopods）══════════════
  {
    // 单条胸足：给定起点与终点，分 5 节 + 弯爪；腿节宽厚、内缘有刺
    let leg(x0, y0, x1, y1, s: 1.0, bend: 1) = {
      // 关节点（沿直线插值，略呈弧）
      let pts = ()
      for k in range(0, 6) {
        let t = k / 5
        let xx = x0 + (x1 - x0) * t + bend * 26 * calc.sin(t * 3.14)
        let yy = y0 + (y1 - y0) * t - bend * 18 * calc.sin(t * 3.14)
        pts.push((xx, yy))
      }
      // 5 节
      let widths = (44, 40, 36, 32, 28)
      for k in range(0, 5) {
        let a = pts.at(k); let b = pts.at(k + 1)
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: edge, thickness: (widths.at(k) * s) * u * 2 + 3pt))
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: plateC, thickness: (widths.at(k) * s) * u * 2))
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: tanL, thickness: (widths.at(k) * s) * u * 0.7))
        // 关节圆
        draw.circle(P(a.at(0), a.at(1)), radius: (widths.at(k) * s * 0.5) * u, fill: plateC, stroke: (paint: edge, thickness: 1.4pt))
        draw.circle(P(a.at(0), a.at(1)), radius: (widths.at(k) * s * 0.34) * u, fill: tanL, stroke: none)
        // 内缘刺（朝向体侧）
        for m in range(0, 3) {
          let t = 0.35 + m * 0.25
          let px = a.at(0) + (b.at(0) - a.at(0)) * t
          let py = a.at(1) + (b.at(1) - a.at(1)) * t
          seta(px, py + 10 * s, 2, 16 * s, th: 1.3pt)
        }
      }
      // 末端爪（弯曲，内缘梳状细刺）
      let q = pts.at(5)
      let claw = ((q.at(0), q.at(1)), (q.at(0) - 26 * s, q.at(1) - 6 * s + 10), (q.at(0) - 34 * s * bend * 0.2 - 6, q.at(1) + 38 * s), (q.at(0) + 22 * s, q.at(1) + 60 * s))
      curve(claw, th: 10pt * s, col: edge, n: 8)
      curve(claw, th: 6pt * s, col: plateC, n: 8)
      for m in range(0, 9) {
        let t = m / 9
        let px = q.at(0) - 20 * s + 44 * s * t
        let py = q.at(1) + 20 * s + 34 * s * t
        seta(px, py, 10 * s, 8 * s, th: 1.0pt)
      }
    }
    // 4 条前胸足（自左体缘向左上/左伸）
    leg(650, 350, 340, 360, s: 1.0, bend: -1)
    leg(640, 440, 320, 430, s: 1.0, bend: -1)
    leg(640, 530, 320, 510, s: 1.0, bend: -1)
    leg(640, 630, 320, 610, s: 1.0, bend: -1)
    // 3 条后胸足（向下后方，细长）
    leg(610, 780, 470, 1080, s: 0.85, bend: 1)
    leg(620, 840, 500, 1140, s: 0.82, bend: 1)
    leg(640, 900, 540, 1180, s: 0.78, bend: 1)
    // 基节板（Coxal plate：体左缘覆盖各足基部的圆叶）
    for yy in (345, 432, 520, 610, 700, 790, 875) {
      oval(600, yy + 8, 54, 40, fill: plateC, sc: edge, th: 1.8pt)
      oval(594, yy, 38, 26, fill: tanL, sc: "#3a2e1e00", th: 0pt)
    }
  }

  // ══════════════ 右侧育卵板（Oostegites，7 片叠瓦状）══════════════
  {
    for k in range(0, 7) {
      let cy = 390 + k * 62
      let cx = 790 - k * 6
      let rx = 148 - k * 6
      let ry = 50
      // 旋转 -8° 的椭圆甲板
      let a = (-7) * 1deg
      let pts = ()
      for i in range(0, 26) {
        let t = i / 26 * 6.2832
        let lx = rx * calc.cos(t); let ly = ry * calc.sin(t)
        pts.push((cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a)))
      }
      blob(pts, if calc.rem(k, 2) == 0 { rgb("#d6c4a4") } else { rgb("#cdb998") }, edge, 1.9pt, n: 8)
      // 甲板边缘高光与暗部
      blob(((cx - rx * 0.7, cy - 6), (cx - rx * 0.3, cy - ry * 0.55), (cx + rx * 0.3, cy - ry * 0.6), (cx + rx * 0.62, cy - 10), (cx + rx * 0.3, cy - ry * 0.2), (cx - rx * 0.3, cy - ry * 0.15)), rgb("#f0e2c8a0"), rgb("#f0e2c800"), 0.2pt, n: 6)
    }
  }

  // ══════════════ 腹面游泳足（Pleopods）与尾肢（Uropods）══════════════
  {
    // 游泳足（纵向卵形囊，内含 6 片叠置的叶状肢）
    oval(850, 1040, 66, 140, fill: rgb("#e8dcc4"), sc: edge, th: 2.0pt)
    for k in range(0, 6) {
      let yy = 930 + k * 42
      oval(850, yy, 56, 30, fill: plateC, sc: edge, th: 1.8pt)
      oval(848, yy - 5, 42, 16, fill: tanL, sc: "#3a2e1e00", th: 0pt)
      for j in range(0, 5) { seta(802, yy + 12, -10, 14, th: 1.1pt); seta(898, yy + 12, 10, 14, th: 1.1pt) }
    }
    // 尾肢（Uropods）：4 片叶状，边缘密生羽状刚毛
    for (cx, cy, rx, ry, ang) in ((616, 1222, 32, 76, -18), (708, 1284, 30, 70, -8), (858, 1250, 34, 78, 12), (930, 1292, 32, 70, 22)) {
      let a = ang * 1deg
      let pts = ()
      for i in range(0, 22) { let t = i / 22 * 6.2832; let lx = rx * calc.cos(t); let ly = ry * calc.sin(t); pts.push((cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))) }
      blob(pts, plateC, edge, 1.8pt, n: 8)
      // 边缘刚毛（向外放射）
      for j in range(0, 22) {
        let t = j / 22 * 6.2832
        if calc.sin(t) > -0.2 {
          let lx = (rx + 4) * calc.cos(t); let ly = (ry + 4) * calc.sin(t)
          let px = cx + lx * calc.cos(a) - ly * calc.sin(a); let py = cy + lx * calc.sin(a) + ly * calc.cos(a)
          seta(px, py, 14 * calc.cos(t) * 0.8, 18 * calc.sin(t) * 0.7 + 8, th: 1.1pt)
        }
      }
    }
  }

  // ══════════════ 头部（Frontal lamina / Clypeus / Labrum / 复眼 / 触角 / 口器）══════════════
  {
    // 额板（Frontal lamina）：头前方形板
    blob(((790, 132), (840, 122), (894, 132), (902, 160), (890, 196), (840, 206), (794, 194), (782, 164)), rgb("#dccaaa"), edge, 2.0pt)
    // 唇基 Clypeus / 上唇 Labrum（前下方小瓣）
    blob(((766, 160), (792, 152), (810, 168), (804, 196), (778, 200), (760, 184)), rgb("#d8c4a4"), edge, 1.8pt)
    blob(((744, 176), (770, 170), (788, 186), (780, 206), (752, 208), (738, 194)), rgb("#cfb998"), edge, 1.8pt)
    // 复眼（右侧大椭圆，密布六角小眼）
    let ex = 944; let ey = 232
    oval(ex, ey, 34, 52, fill: rgb("#c88a6a"), sc: edge, th: 2.0pt)
    for r in range(0, 9) {
      for c in range(0, 6) {
        let px = ex - 24 + c * 9 + calc.rem(r, 2) * 4.5
        let py = ey - 44 + r * 10.5
        if ((px - ex) / 30) * ((px - ex) / 30) + ((py - ey) / 46) * ((py - ey) / 46) < 1.0 {
          draw.circle(P(px, py), radius: 4.2 * u, fill: rgb("#8a4a3a"), stroke: (paint: rgb("#4a2a1e"), thickness: 0.6pt))
        }
      }
    }
    // 头部中央口器区（矩形窗内的附肢：大颚、小颚等简画）
    oval(858, 310, 76, 120, fill: rgb("#e2d4bc"), sc: edge, th: 1.6pt)
    blob(((832, 232), (870, 226), (892, 252), (886, 300), (866, 322), (842, 312), (830, 274)), rgb("#d8c6a6"), edge, 1.6pt)
    blob(((878, 262), (902, 276), (908, 322), (888, 350), (866, 336), (862, 296)), rgb("#cfbb9a"), edge, 1.6pt)
    blob(((826, 330), (858, 320), (876, 348), (868, 398), (842, 410), (818, 382)), rgb("#d8c6a6"), edge, 1.6pt)
    // 口器上的细刚毛
    for j in range(0, 5) { seta(836 + j * 6, 244 + j * 12, -12, 6, th: 1.1pt) }

    // 第一触角 A1（Peduncle 柄 3 节 + Flagellum 鞭 14 节）
    let a1 = ((900, 150), (950, 146), (1000, 142), (1050, 140), (1100, 136))
    for i in range(0, a1.len() - 1) {
      let p = a1.at(i); let q = a1.at(i + 1)
      line(p.at(0), p.at(1), q.at(0), q.at(1), th: 20pt * 0.55, col: edge)
      line(p.at(0), p.at(1), q.at(0), q.at(1), th: 20pt * 0.55 - 2.4pt, col: plateC)
      draw.circle(P(p.at(0), p.at(1)), radius: 9 * u, fill: plateC, stroke: (paint: edge, thickness: 1.2pt))
    }
    // A1 鞭节（细长，向右上）
    let f1 = ((1100, 136), (1160, 128), (1230, 120), (1300, 112), (1370, 108))
    curve(f1, th: 4.6pt, col: edge, n: 10)
    curve(f1, th: 2.8pt, col: plateC, n: 10)
    for j in range(0, 15) {
      let t = j / 15
      let px = 1100 + 270 * t; let py = 136 - 28 * t
      line(px, py - 6, px, py + 6, th: 0.9pt, col: edge)
      seta(px, py - 5, 4, -9, th: 0.9pt)
    }
    // 第二触角 A2（柄粗 + 鞭节向右下）
    let a2 = ((940, 180), (980, 196), (1020, 216), (1056, 238))
    for i in range(0, a2.len() - 1) {
      let p = a2.at(i); let q = a2.at(i + 1)
      line(p.at(0), p.at(1), q.at(0), q.at(1), th: 12pt, col: edge)
      line(p.at(0), p.at(1), q.at(0), q.at(1), th: 9pt, col: plateC)
      draw.circle(P(p.at(0), p.at(1)), radius: 8 * u, fill: plateC, stroke: (paint: edge, thickness: 1.2pt))
    }
    let f2 = ((1056, 238), (1090, 264), (1130, 292), (1168, 318), (1202, 340))
    curve(f2, th: 4.2pt, col: edge, n: 10)
    curve(f2, th: 2.5pt, col: plateC, n: 10)
    for j in range(0, 13) {
      let t = j / 13
      let px = 1056 + 146 * t; let py = 238 + 102 * t
      line(px - 5 * 0.7, py + 5 * 0.7, px + 5 * 0.7, py - 5 * 0.7, th: 0.9pt, col: edge)
      seta(px + 3, py - 4, 8, -6, th: 0.9pt)
    }
  }

  // ══════════════ 左下放大框：胸足分节（Basis…Dactylus）══════════════
  {
    draw.rect(P(172, 1104), P(422, 1404), fill: none, stroke: (paint: black, thickness: 1.6pt))
    // 一条胸足（弯曲，6 节：底节→指节）
    let segs = (
      ((200, 1170), (270, 1120), 30), // Basis
      ((270, 1120), (300, 1168), 26), // Ischium
      ((300, 1168), (312, 1218), 24), // Merus
      ((312, 1218), (330, 1262), 22), // Carpus
      ((330, 1262), (352, 1310), 20), // Propodus
    )
    for (a, b, w) in segs {
      line(a.at(0), a.at(1), b.at(0), b.at(1), th: w * 0.75pt, col: edge)
      line(a.at(0), a.at(1), b.at(0), b.at(1), th: w * 0.75pt - 2.4pt, col: plateC)
      draw.circle(P(a.at(0), a.at(1)), radius: w * 0.34 * u, fill: plateC, stroke: (paint: edge, thickness: 1.2pt))
    }
    // 指节（Dactylus，弯爪）
    let q = (352, 1310)
    curve(((352, 1310), (382, 1330), (392, 1360), (374, 1388)), th: 10pt, col: edge, n: 8)
    curve(((352, 1310), (382, 1330), (392, 1360), (374, 1388)), th: 6pt, col: plateC, n: 8)
    // 刚毛
    for j in range(0, 5) { seta(320 + j * 12, 1320 + j * 6, 10, 6, th: 1.0pt) }
    // 引线到左侧六个分节标签
    let labels = (("底节", 1140), ("座节", 1190), ("长节", 1240), ("腕节", 1290), ("掌节", 1340), ("指节", 1390))
    let pts = ((236, 1148), (286, 1140), (306, 1192), (321, 1240), (342, 1286), (372, 1356))
    for i in range(0, 6) {
      let lab = labels.at(i); let p = pts.at(i)
      T(70, lab.at(1), [#lab.at(0)], size: 9.5pt, anchor: "start")
      draw.circle(P(p.at(0), p.at(1)), radius: 4 * u, fill: black, stroke: none)
      draw.line(P(168, lab.at(1) + 1), P(p.at(0), p.at(1)), stroke: (paint: black, thickness: 1.2pt))
    }
  }

  // ══════════════ 右侧放大框：口器（Mandible / Labium / Maxillula / Maxilla / Maxilliped）══════════════
  {
    draw.rect(P(1352, 624), P(1662, 1404), fill: none, stroke: (paint: black, thickness: 1.6pt))
    // —— Mandible（大颚，顶部最大）——
    blob(((1386, 682), (1420, 664), (1460, 680), (1474, 720), (1466, 768), (1438, 792), (1404, 782), (1384, 750), (1378, 710)), rgb("#d8c6a6"), edge, 1.8pt)
    // 切齿突（左侧带齿）与臼齿突
    for j in range(0, 5) { line(1380, 716 + j * 10, 1362, 718 + j * 10, th: 3.0pt, col: edge) }
    blob(((1366, 704), (1384, 698), (1390, 742), (1374, 752), (1360, 730)), rgb("#c8b490"), edge, 1.4pt)
    // 触须（3 节 + 羽状刚毛）
    let mp = ((1456, 680), (1476, 654), (1494, 628), (1502, 596))
    for i in range(0, 3) { let p = mp.at(i); let q = mp.at(i + 1); line(p.at(0), p.at(1), q.at(0), q.at(1), th: 6pt, col: edge); line(p.at(0), p.at(1), q.at(0), q.at(1), th: 3.6pt, col: plateC) }
    for j in range(0, 8) { seta(1500 - j, 610 - j * 8, 14, -6, th: 1.0pt); seta(1500 - j, 610 - j * 8, 12, 4, th: 0.9pt) }
    T(1508, 700, [大颚], size: 9.5pt, anchor: "start")
    draw.line(P(1478, 700), P(1520, 700), stroke: (paint: black, thickness: 0pt))

    // —— Labium（下唇）——
    blob(((1414, 862), (1444, 850), (1472, 864), (1472, 896), (1446, 918), (1416, 906), (1406, 884)), rgb("#d8c6a6"), edge, 1.8pt)
    curve(((1408, 868), (1398, 880), (1404, 894)), th: 3pt, col: edge)
    for j in range(0, 5) { seta(1416 + j * 8, 856, -6 + j * 2, -12, th: 1.0pt) }
    T(1508, 918, [下唇], size: 9.5pt, anchor: "start")

    // —— Maxillula M1 ——
    blob(((1414, 984), (1444, 968), (1472, 978), (1484, 1012), (1470, 1046), (1440, 1060), (1414, 1046), (1402, 1014)), rgb("#d8c6a6"), edge, 1.8pt)
    for j in range(0, 8) { seta(1420 + j * 6, 978 + j * 3, -14 - j, -16, th: 1.0pt) }
    blob(((1474, 1000), (1490, 1010), (1488, 1034), (1470, 1036)), rgb("#c8b490"), edge, 1.4pt)
  T(1500, 1022, [小颚(M1)], size: 9pt, anchor: "start")

    // —— Maxilla M2 ——
    blob(((1416, 1114), (1446, 1098), (1474, 1108), (1486, 1142), (1472, 1176), (1442, 1190), (1416, 1176), (1404, 1144)), rgb("#d8c6a6"), edge, 1.8pt)
    for j in range(0, 8) { seta(1422 + j * 7, 1112 + j * 3, -14, -14, th: 1.0pt) }
    blob(((1480, 1156), (1496, 1166), (1494, 1184), (1476, 1184)), rgb("#c8b490"), edge, 1.4pt)
  T(1505, 1150, [第二小颚], size: 8.5pt, anchor: "start")
  T(1505, 1186, [(M2)], size: 8.5pt, anchor: "start")

    // —— Maxilliped（颚足，多节 + 长刚毛）——
    let mxp = (((1420, 1310), (1436, 1258)), ((1436, 1258), (1454, 1234)), ((1454, 1234), (1478, 1246)), ((1478, 1246), (1484, 1290)), ((1484, 1290), (1462, 1322)), ((1462, 1322), (1440, 1344)))
    for (a, b) in mxp { line(a.at(0), a.at(1), b.at(0), b.at(1), th: 13pt, col: edge); line(a.at(0), a.at(1), b.at(0), b.at(1), th: 9.6pt, col: plateC); draw.circle(P(a.at(0), a.at(1)), radius: 7 * u, fill: plateC, stroke: (paint: edge, thickness: 1.2pt)) }
    for j in range(0, 8) { seta(1420 + j * 3, 1300 - j * 6, -14, -10, th: 1.0pt) }
    for j in range(0, 6) { seta(1462 + j * 2, 1326 + j * 4, 14, 4, th: 1.0pt) }
    T(1515, 1310, [颚足], size: 9.5pt, anchor: "start")
  }

  // ══════════════ 标注文字与引线 ══════════════
  {
    // 顶部左侧
    T(902, 22, [额板], size: 12pt)
    lead(896, 30, 806, 146)
    T(566, 100, [唇基], size: 12pt)
    lead(620, 106, 790, 180)
    T(356, 154, [上唇], size: 12pt)
    lead(430, 160, 766, 186)
    // 顶部右侧（触角各部位）
    T(1646, 40, [第一触角（A1）], size: 12pt, anchor: "east")
    lead(1420, 44, 1270, 122)
    T(1152, 164, [柄节], size: 12pt, anchor: "start")
    lead(1150, 168, 1010, 145)
    T(1236, 232, [鞭节], size: 12pt, anchor: "start")
    lead(1230, 236, 1160, 128)
    T(1646, 326, [第二触角（A2）], size: 12pt, anchor: "east")
    lead(1315, 328, 1168, 320)
  T(1264, 454, [复眼], size: 12pt, anchor: "start")
    lead(1258, 442, 976, 262)
    // 左侧胸足括号与标注
    T(212, 590, [胸足], size: 12pt, weight: "bold", ang: -90deg)
    line(244, 292, 244, 876, th: 2.6pt)
    line(228, 292, 260, 292, th: 2.6pt); line(228, 876, 260, 876, th: 2.6pt)
    // 基节板
    T(342, 776, [底节板], size: 12pt)
    lead(416, 776, 592, 732)
    // 右侧：Oostegites / Pleopods / Uropod
    T(1150, 720, [育卵板], size: 12pt, anchor: "start")
    lead(1146, 716, 872, 632)
    T(1170, 1082, [腹肢], size: 12pt, anchor: "start")
    lead(1166, 1078, 862, 966)
    T(1178, 1262, [尾肢], size: 12pt, anchor: "start")
    lead(1172, 1264, 940, 1306)
  }
})
