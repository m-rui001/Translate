// ── 图 6.20 双壳状甲壳类（鳃足类型）侧面内部解剖：半透明背甲（Carapace）、
// 胚胎（Embryos）、t1–t6 躯干肢基、胸足 1–6、触角（Antennules）、口锥（Oral cone）、
// 卵巢（Ovary）、腹节 I–V、成对尾叉（Paired furcal rami）与尾节刺（Telson spines）。
// 原图 1250×1134；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.754cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1134
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -13.154cm), fill: white, stroke: none)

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
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(x2, y2), radius: 5 * u, fill: black, stroke: none)
  }
  let edge = rgb("#3a2a20")

  // ══════════════ 背甲（半透明大卵形，左下开口）══════════════
  {
    let cara = ((250, 150), (330, 92), (430, 68), (540, 70), (650, 100), (750, 150), (850, 215), (940, 300), (1010, 400), (1050, 510), (1058, 600), (1030, 690), (970, 750), (890, 790), (780, 800), (670, 780), (560, 750), (470, 720), (390, 690), (320, 640), (270, 560), (245, 460), (238, 360), (238, 250))
    blob(cara, rgb("#c8b4ae"), rgb("#4a3a34"), 2.4pt, n: 12)
    // 背甲内层亮区
    blob(((290, 190), (360, 130), (460, 105), (560, 110), (660, 140), (760, 195), (860, 270), (940, 360), (1000, 470), (1016, 570), (992, 660), (930, 720), (840, 750), (740, 752), (640, 735), (540, 710), (455, 680), (385, 640), (325, 580), (290, 480), (278, 360), (278, 260)), rgb("#e0d0c8"), rgb("#e0d0c800"), 0.2pt, n: 10)
    // 左内缘一列锯齿状小片（约 20 片）
    for j in range(0, 20) {
      let t = j / 19
      let ang = (170 + t * 120) * 1deg
      let cx = 330 + 105 * calc.cos(ang); let cy = 445 + 300 * calc.sin(ang)
      let a2 = (ang + 90deg)
      let p1 = (cx - 26 * calc.cos(ang * 0.3), cy - 4); let p2 = (cx + 22 * calc.cos(a2 * 0.2), cy + 8)
      let q = ((cx - 20, cy - 14), (cx + 6, cy - 16), (cx + 18, cy + 2), (cx + 6, cy + 16), (cx - 18, cy + 14), (cx - 24, cy))
      blob(q, rgb("#a88e86"), rgb("#4a3a34"), 1.4pt, n: 6)
      draw.circle(P(cx - 2, cy), radius: 9 * u, fill: rgb("#c4aca4"), stroke: (paint: rgb("#6a5a54"), thickness: 1.0pt))
    }
    // 左内缘红褐色纵带（肌肉/韧带）
    curve(((300, 128), (282, 230), (278, 340), (288, 440), (310, 530), (350, 610)), th: 14pt, col: "#4a2418", n: 10)
    curve(((300, 128), (282, 230), (278, 340), (288, 440), (310, 530), (350, 610)), th: 8pt, col: "#a84a30", n: 10)
  }

  // ══════════════ 胚胎（约 60 枚黄色球，位于左上方腔室）══════════════
  {
    for r in range(0, 10) {
      for c in range(0, 7) {
        let j = r * 7 + c
        let px = 340 + c * 42 + calc.rem(r, 2) * 19 + calc.rem(j * 11, 17) - 6
        let py = 155 + r * 43 + calc.rem(c * 7 + r * 3, 15) - 7
        // 限定在胚胎区椭圆内
        if ((px - 470) / 165) * ((px - 470) / 165) + ((py - 360) / 210) * ((py - 360) / 210) < 0.92 and px > 300 + (py - 360) * 0.06 {
          let rr = 15 + calc.rem(j, 3) * 1.6
          draw.circle(P(px, py), radius: (rr * u, rr * 1.05 * u), fill: rgb("#e6d870"), stroke: (paint: rgb("#a89838"), thickness: 1.8pt))
          draw.circle(P(px - 5, py - 5), radius: rr * 0.36 * u, fill: rgb("#f6eea8"), stroke: none)
          draw.circle(P(px + 5, py + 5), radius: rr * 0.22 * u, fill: rgb("#c8b850"), stroke: none)
        }
      }
    }
  }

  // ══════════════ 躯干/头体（tan 色，含眼）与 t1–t6 肢基 ══════════════
  {
    let tan = rgb("#d8a684"); let tanL = rgb("#ecc4a2"); let tanD = rgb("#6a4630")
    // 主躯干（自头端向右下的大块）
    let trunk = ((596, 368), (660, 300), (740, 268), (820, 286), (880, 340), (930, 410), (960, 480), (980, 560), (990, 640), (970, 700), (920, 730), (850, 740), (790, 720), (740, 690), (700, 640), (662, 580), (640, 520), (616, 460))
    blob(trunk, tan, tanD, 2.0pt, n: 10)
    // 高光/暗部
    blob(((660, 360), (720, 310), (790, 300), (850, 330), (900, 400), (930, 480), (930, 540), (880, 560), (820, 540), (760, 500), (700, 450), (660, 410)), rgb("#ecc4a2"), rgb("#ecc4a200"), 0.2pt, n: 8)
    blob(((700, 600), (790, 580), (860, 600), (920, 650), (900, 700), (830, 730), (750, 700), (710, 660)), rgb("#c08c6a"), rgb("#c08c6a00"), 0.2pt, n: 8)
    // 大眼（黑色椭圆 + 高光）
    oval(742, 362, 46, 44, fill: rgb("#0e0c0a"), sc: rgb("#0e0c0a"), th: 1pt)
    draw.circle(P(726, 346), radius: 10 * u, fill: rgb("#e8e8e8"), stroke: none)
    draw.circle(P(720, 340), radius: 4 * u, fill: rgb("#ffffff"), stroke: none)
    // 头端触角叶（右上方的 4 个指状叶）
    for (lx, ly, rx, ry, ang) in ((870, 470, 54, 26, 62), (900, 520, 52, 26, 44), (930, 566, 56, 26, 26), (950, 600, 60, 26, 8)) {
      let pts = ()
      for k in range(0, 16) {
        let t = k / 16 * 6.2832
        let ex = rx * calc.cos(t); let ey = ry * calc.sin(t)
        let dx = lx + 46 + ex * calc.cos(-ang * 1deg) - ey * calc.sin(-ang * 1deg)
        let dy = ly + ex * calc.sin(-ang * 1deg) + ey * calc.cos(-ang * 1deg)
        pts.push((dx, dy))
      }
      blob(pts, rgb("#d8a684"), tanD, 1.8pt, n: 6)
      blob(pts.map(q => (lx + (q.at(0) - lx) * 0.82, ly + (q.at(1) - ly) * 0.7)), rgb("#ecc4a2"), rgb("#ecc4a200"), 0.2pt, n: 6)
    }
    // 触角叶端部的长刚毛扇（向右）
    for j in range(0, 9) {
      curve(((995, 478 + j * 15), (1022, 470 + j * 16), (1062, 450 + j * 18)), th: 1.5pt, col: edge, n: 6)
    }
    for j in range(0, 6) { curve(((980, 640), (1010, 656), (1046, 676 + j * 4)), th: 1.5pt, col: edge, n: 5) }

    // t1–t6 肢基（由前向后依次变窄的菱形/盾形叶，附 t 标注）
    let lobes = (
      ("t1", ((598, 360), (650, 330), (706, 356), (724, 420), (712, 486), (668, 520), (620, 500), (596, 440))),
      ("t2", ((540, 388), (596, 360), (648, 396), (656, 462), (636, 522), (588, 540), (540, 502), (526, 446))),
      ("t3", ((500, 452), (548, 416), (598, 440), (612, 500), (592, 556), (544, 574), (498, 540), (484, 490))),
      ("t4", ((446, 512), (496, 474), (552, 490), (566, 548), (540, 606), (488, 630), (438, 598), (428, 546))),
      ("t5", ((400, 582), (448, 540), (506, 556), (520, 612), (488, 664), (434, 682), (392, 648), (382, 610))),
      ("t6", ((402, 650), (446, 624), (488, 644), (492, 700), (466, 752), (424, 764), (396, 728), (390, 686))),
    )
    for (lb, pts) in lobes {
      blob(pts, rgb("#d8a47c"), tanD, 1.9pt, n: 8)
      // 内侧亮带
      let cxn = pts.map(q => (q.at(0) * 0.86 + 90, q.at(1) * 0.86 + 75))
      blob(cxn, rgb("#ecc09c"), rgb("#ecc09c00"), 0.2pt, n: 6)
    }
    T(652, 408, [t1], size: 12pt)
    T(590, 462, [t2], size: 12pt)
    T(546, 512, [t3], size: 12pt)
    T(496, 570, [t4], size: 12pt)
    T(448, 640, [t5], size: 12pt)
    T(440, 704, [t6], size: 12pt)

    // 胸足 1–6：自各肢基末端斜向下伸出的细长分节足，端部具刚毛束
    for k in range(0, 6) {
      let bx = 560 + k * 30; let by = 536 + k * 36
      let pts = ((bx, by), (bx + 18 + k * 3, by + 46), (bx + 30 + k * 6, by + 96), (bx + 36 + k * 8, by + 144))
      curve(pts, th: 8pt, col: tanD, n: 8)
      curve(pts, th: 5pt, col: rgb("#d0a47e"), n: 8)
      // 羽状刚毛（下端一簇）
      for j in range(0, 5) {
        let sx = bx + 36 + k * 8 + j * 5 - 8
        curve(((sx, by + 142), (sx - 4 + j * 2, by + 174), (sx - 6 + j * 4, by + 206 + calc.rem(j, 3) * 10)), th: 1.4pt, col: edge, n: 6)
      }
    }
  }

  // ══════════════ 口锥、卵巢、腹节与尾叉 ══════════════
  {
    let tan = rgb("#d8a684"); let tanL = rgb("#ecc4a2"); let tanD = rgb("#6a4630")
    // 卵巢（腹侧中部一团半透明分叶）
    for (ox, oy, rx, ry) in ((700, 672, 30, 26), (736, 652, 28, 24), (770, 670, 30, 26), (744, 696, 32, 26), (706, 706, 24, 22), (782, 704, 22, 20)) {
      oval(ox, oy, rx, ry, fill: rgb("#d8d4cc"), sc: rgb("#5a544a"), th: 1.6pt)
      oval(ox - 4, oy - 4, rx * 0.55, ry * 0.5, fill: rgb("#f0ece4"), sc: rgb("#f0ece400"), th: 0.2pt)
    }
    // 口锥（自口部向右下伸出的长锥体 + 刚毛）
    blob(((812, 626), (860, 640), (916, 668), (966, 690), (996, 702), (988, 722), (940, 720), (880, 706), (830, 686), (804, 660)), rgb("#d8a684"), tanD, 2.0pt, n: 10)
    blob(((832, 648), (890, 668), (946, 692), (972, 704), (920, 700), (866, 690), (838, 672)), rgb("#ecc4a2"), rgb("#ecc4a200"), 0.2pt, n: 6)
    for j in range(0, 8) { line(818 + j * 8, 654 + j * 4, 836 + j * 8, 676 + j * 4, th: 1.6pt, col: edge) }
    for j in range(0, 5) { curve(((980, 706 + j * 3), (1020, 720 + j * 4), (1054, 742 + j * 5)), th: 1.5pt, col: edge, n: 5) }

    // 腹节 I–V（5 节弯曲排列）
    let segs = (
      ("I", ((480, 746), (522, 730), (552, 756), (560, 800), (540, 836), (500, 842), (472, 816), (468, 776))),
      ("II", ((484, 822), (526, 806), (558, 830), (560, 874), (532, 904), (492, 902), (474, 874), (472, 846))),
      ("III", ((478, 884), (514, 870), (540, 890), (536, 922), (508, 940), (478, 932), (466, 908))),
      ("IV", ((462, 924), (494, 912), (516, 928), (508, 954), (480, 964), (456, 950), (452, 936))),
      ("V", ((424, 936), (462, 926), (492, 946), (490, 984), (460, 1002), (426, 992), (410, 966))),
    )
    for (nm, pts) in segs {
      blob(pts, rgb("#d8a684"), tanD, 2.0pt, n: 8)
      blob(pts.map(q => (q.at(0) * 0.85 + 70, q.at(1) * 0.85 + 140)), rgb("#ecc4a2"), rgb("#ecc4a200"), 0.2pt, n: 6)
    }
    T(510, 786, [I], size: 12pt)
    T(516, 858, [II], size: 12pt)
    T(502, 908, [III], size: 12pt)
    T(484, 940, [IV], size: 11pt)
    T(450, 966, [V], size: 12pt)

    // 成对尾叉（Paind furcal rami）：两根长锥形叶，向左伸出 + 长刚毛
    blob(((438, 948), (400, 930), (300, 920), (190, 918), (110, 922), (104, 932), (180, 944), (300, 954), (410, 972), (446, 978)), rgb("#c89470"), tanD, 2.0pt, n: 10)
    blob(((436, 982), (392, 976), (300, 978), (204, 990), (128, 994), (120, 1000), (196, 1006), (300, 1002), (400, 1000), (442, 998)), rgb("#c08c68"), tanD, 2.0pt, n: 10)
    for j in range(0, 8) {
      curve(((320 - j * 26, 930), (250 - j * 28, 900 - j * 4), (140 - j * 12, 848 - j * 6)), th: 1.5pt, col: edge, n: 7)
    }
    for j in range(0, 6) {
      curve(((286 - j * 26, 988), (200 - j * 22, 1014 + j * 2), (110 - j * 6, 1010 + j * 4)), th: 1.5pt, col: edge, n: 7)
    }
    // 尾节刺（Telson spines）：末端数根短刺
    for j in range(0, 5) {
      let ang = (-10 - j * 16) * 1deg
      curve(((408, 978), (390 + 20 * calc.cos(ang), 1000 - 20 * calc.sin(ang)), (386 + 48 * calc.cos(ang), 1018 - 48 * calc.sin(ang))), th: 4.0pt, col: tanD, n: 5)
      curve(((408, 978), (390 + 20 * calc.cos(ang), 1000 - 20 * calc.sin(ang)), (386 + 48 * calc.cos(ang), 1018 - 48 * calc.sin(ang))), th: 2.0pt, col: rgb("#d8a684"), n: 5)
    }
    for j in range(0, 4) { curve(((410, 990), (400 + j * 6, 1020), (410 + j * 12, 1046)), th: 3.4pt, col: tanD, n: 5) }
  }

  // ══════════════ 左侧分区括号（Head / Thorax / Abdomen）══════════════
  {
    let brace(x, y0, y1, cap: 20, th: 3.0pt) = {
      line(x, y0, x, y1, th: th); line(x - cap, y0, x + cap, y0, th: th); line(x - cap, y1, x + cap, y1, th: th)
    }
    brace(56, 232, 348)
    brace(56, 352, 768)
    brace(56, 772, 1002)
  T(42, 290, [头], size: 17pt, weight: "bold", ang: -90deg)
  T(42, 560, [胸], size: 17pt, weight: "bold", ang: -90deg)
  T(42, 888, [腹], size: 16pt, weight: "bold", ang: -90deg)
  }

  // ══════════════ 标注与引线 ══════════════
  {
    T(950, 18, [胚胎], size: 14pt)
    lead(840, 28, 540, 168)
    T(1134, 114, [背甲], size: 14pt)
    lead(1028, 118, 760, 168)
    T(1142, 580, [第一触角], size: 13pt)
    lead(1056, 578, 980, 582)
    T(1122, 808, [口锥], size: 14pt)
    lead(1044, 790, 952, 702)
    T(932, 900, [卵巢], size: 14pt)
    lead(868, 880, 780, 696)
    T(730, 1040, [胸足 1–6], size: 14pt)
    lead(694, 1004, 690, 876)
    // 胸足括号（下方）
    curve(((606, 842), (622, 868), (700, 874), (778, 852)), th: 2.6pt, col: black, n: 8)
  T(216, 1098, [成对尾叉], size: 14pt)
    lead(160, 1072, 168, 950)
    lead(266, 1074, 296, 966)
    T(424, 1078, [尾节刺], size: 14pt)
    lead(388, 1056, 365, 1010)
  }
})
