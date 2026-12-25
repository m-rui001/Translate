// ── 图 6.21 寄生甲壳类生活史（1 内部/外部结构，2–6 各期幼体与成体；
// 2 腹面观 cyprid、3 雌性 cyprid、5 雄性 cyprid、6 成体♀、4 宿主体内包囊）。
// 原图 1250×1089；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.232cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1089
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.632cm), fill: white, stroke: none)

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
  // 颗粒纹理（不规则小点）
  let grain(cx, cy, rx, ry, n, col, r: 2.0) = {
    for j in range(0, n) {
      let a = calc.rem(j * 137.5, 360) * 1deg
      let rr = calc.sqrt(calc.rem(j * 0.618, 1.0))
      let px = cx + rx * rr * calc.cos(a); let py = cy + ry * rr * calc.sin(a)
      draw.circle(P(px, py), radius: (r + calc.rem(j, 3) * 0.7) * u, fill: C(col), stroke: none)
    }
  }
  // 沿路径的一排细毛/刺
  let fringe(pts, len: 20, side: 1, n: 14, th: 1.6pt, col: "#3a2c20") = {
    let pp = cr(pts, closed: false, n: n)
    for i in range(0, pp.len() - 1) {
      let a = pp.at(i); let b = pp.at(i + 1)
      let dx = (b.at(0) - a.at(0)) / u; let dy = (b.at(1) - a.at(1)) / u
      let L = calc.sqrt(dx * dx + dy * dy)
      if L > 0.001 {
        let nx = -dy / L * side; let ny = dx / L * side
        draw.line(a, (a.at(0) + nx * len * u, a.at(1) + ny * len * u), stroke: (paint: C(col), thickness: th))
      }
    }
  }
  let edge = rgb("#3a2a20"); let teal = rgb("#6cc4b8"); let redc = rgb("#ec7a76"); let blue = rgb("#1e4a7a")
  let arrow(pts, col, th: 14pt, scale: 2.2, n: 14) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  // 分节附肢（细长，描边）
  let leg(pts, w: 7, col: "#d8b090", colD: "#5a4030") = {
    curve(pts, th: w * 1pt + 3pt, col: colD, n: 8)
    curve(pts, th: w * 1pt, col: col, n: 8)
    // 关节小圆
    for p in pts { draw.circle(P(p.at(0), p.at(1)), radius: (w * 0.62) * u, fill: C(col), stroke: (paint: C(colD), thickness: 1.2pt)) }
  }
  // 长刚毛束
  let fan(x, y, dx, dy, n: 8, len: 60, spread: 0.55, th: 1.4pt, col: "#3a2c20") = {
    let base = calc.atan2(dy, dx)
    for j in range(0, n) {
      let a = base + (-spread + j * (2 * spread / (n - 1))) * 1deg
      let ex = x + len * calc.cos(a); let ey = y + len * calc.sin(a)
      let mx = x + len * 0.5 * calc.cos(a - 0.08rad); let my = y + len * 0.5 * calc.sin(a - 0.08rad)
      curve(((x, y), (mx, my), (ex, ey)), th: th, col: col, n: 6)
    }
  }

  // ══════════════ 1 内部结构（左侧大剖面）══════════════
  {
    // 外部轮廓（粗毛状周缘）
    let outerp = ((24, 470), (36, 372), (88, 300), (160, 264), (240, 260), (305, 286), (350, 350), (352, 430), (330, 505), (306, 565), (330, 640), (322, 700), (270, 722), (200, 700), (120, 660), (58, 600), (30, 530))
    blob(outerp, rgb("#5a3f28"), rgb("#2a1c10"), 2.2pt, n: 12)
    // 周缘细毛（沿上半与左下轮廓，向外）
    fringe(((24, 470), (36, 372), (88, 300), (160, 264), (240, 260), (305, 286), (350, 350), (352, 430)), len: 28, side: -1, n: 30)
    fringe(((58, 600), (120, 660), (200, 700), (270, 722), (322, 700)), len: 22, side: -1, n: 20)
    // 内部褐色组织斑块（浅褐/橙褐交错）
    blob(((60, 380), (120, 310), (200, 300), (250, 350), (230, 420), (180, 470), (120, 520), (70, 500)), rgb("#8a5c34"), rgb("#3a2414"), 1.8pt, n: 8)
    blob(((80, 540), (150, 520), (220, 560), (250, 620), (220, 680), (150, 660), (90, 610)), rgb("#6e4a2c"), rgb("#2a1c10"), 1.6pt, n: 8)
    // 浅色 C 形管（内部构造）
    curve(((140, 330), (210, 318), (290, 350), (328, 410), (322, 480), (286, 560), (250, 620), (236, 680)), th: 44pt, col: "#c8b8ac", n: 12)
    curve(((140, 330), (210, 318), (290, 350), (328, 410), (322, 480), (286, 560), (250, 620), (236, 680)), th: 34pt, col: "#b8a698", n: 12)
    // 管内橙色颗粒团（沿 C 形排列）
    for (gx, gy, grx, gry) in ((170, 350, 36, 30), (232, 360, 38, 28), (286, 400, 30, 34), (296, 468, 26, 34), (276, 540, 28, 34), (250, 600, 26, 32)) {
      oval(gx, gy, grx, gry, fill: rgb("#d87838"), sc: rgb("#7a3a14"), th: 1.8pt)
      grain(gx, gy, grx * 0.82, gry * 0.82, 42, rgb("#f0a050"), r: 1.8)
      grain(gx, gy, grx * 0.82, gry * 0.82, 22, rgb("#a84a1c"), r: 1.6)
    }
    // 灰色横纹带（右侧管壁）
    curve(((318, 380), (284, 440), (260, 510), (244, 580), (236, 650)), th: 18pt, col: "#8a8078", n: 10)
    curve(((318, 380), (284, 440), (260, 510), (244, 580), (236, 650)), th: 13pt, col: "#c0b8ae", n: 10)
    for j in range(0, 11) { line(306 - j * 6, 390 + j * 24, 292 - j * 6, 400 + j * 24, th: 1.0pt, col: "#4a423a") }
    // 左侧纵排橙色卵粒（3 大团）
    for (ox, oy, rx, ry) in ((76, 390, 26, 34), (66, 460, 28, 36), (62, 530, 26, 32)) {
      oval(ox, oy, rx, ry, fill: rgb("#d87838"), sc: rgb("#6a3010"), th: 2.0pt)
      grain(ox, oy, rx * 0.8, ry * 0.8, 34, rgb("#f0a050"), r: 2.0)
    }
    // 中央橙色团块与大球
    blob(((186, 450), (232, 432), (282, 450), (300, 486), (290, 540), (250, 570), (200, 566), (176, 520)), rgb("#d87c3c"), rgb("#7a3a14"), 1.8pt, n: 8)
    grain(228, 500, 56, 56, 60, rgb("#f0a050"), r: 1.8)
    grain(228, 500, 56, 56, 26, rgb("#a84a1c"), r: 1.8)
    oval(196, 512, 22, 42, fill: rgb("#e08a40"), sc: rgb("#7a3a14"), th: 2.0pt)
    // 深绿色镰状带
    curve(((218, 432), (244, 470), (250, 520), (242, 562)), th: 12pt, col: "#2a5a3a", n: 8)
    curve(((218, 432), (244, 470), (250, 520), (242, 562)), th: 7pt, col: "#4a8a5a", n: 8)
    // 蓝色小圈（顶部幼体）
    draw.circle(P(184, 318), radius: 42 * u, fill: rgb("#c8d8c8"), stroke: (paint: blue, thickness: 4.0pt))
    oval(184, 318, 30, 28, fill: rgb("#e0d8b8"), sc: rgb("#4a5a3a"), th: 1.6pt)
    grain(184, 318, 24, 22, 22, rgb("#d8c050"), r: 3.2)
    grain(184, 318, 20, 18, 12, rgb("#4aa89a"), r: 2.6)
    // 标号 1
    T(34, 296, [1], size: 18pt, weight: "bold")
    T(440, 618, [内部结构], size: 15pt, weight: "bold")
  }

  // ══════════════ External 外部结构（左下方淡色卵形）══════════════
  {
    let ext = ((22, 712), (80, 632), (170, 580), (270, 560), (338, 590), (356, 660), (340, 740), (326, 820), (298, 890), (240, 930), (160, 952), (90, 948), (42, 910), (24, 830), (18, 770))
    blob(ext, rgb("#e4e0b4"), rgb("#6a6840"), 2.2pt, n: 12)
    blob(((56, 700), (120, 630), (220, 598), (300, 606), (326, 670), (312, 750), (290, 820), (250, 880), (180, 910), (110, 910), (64, 872), (46, 800), (44, 750)), rgb("#eeecc6"), rgb("#eeecc600"), 0.2pt, n: 10)
    // 中部纵向管状凹陷（两块长形轮廓）
    blob(((150, 640), (184, 616), (222, 632), (218, 690), (200, 742), (170, 760), (146, 730), (140, 682)), rgb("#e2deb0"), rgb("#6a6840"), 1.8pt, n: 8)
    blob(((232, 628), (270, 614), (306, 640), (300, 700), (280, 756), (252, 788), (226, 772), (216, 720), (220, 670)), rgb("#e2deb0"), rgb("#6a6840"), 1.8pt, n: 8)
    curve(((140, 618), (190, 596), (250, 604), (318, 630), (330, 690), (314, 770), (290, 840), (240, 900)), th: 1.6pt, col: "#6a6840")
    // 点列（成排的小圆圈与实点，沿弧线排列）
    for row in range(0, 4) {
      for j in range(0, 12) {
        let t = j / 11
        let px = 60 + t * 260 + row * 6 - 12
        let py = 618 + row * 20 + 46 * calc.sin(t * 3.14) + (if row == 2 { 150 } else { 0 })
        draw.circle(P(px, py), radius: 2.6 * u, fill: rgb("#5a5a34"), stroke: none)
      }
    }
    for row in range(0, 3) {
      for j in range(0, 11) {
        let t = j / 10
        draw.circle(P(56 + t * 70, 660 + row * 22 + t * 40), radius: 2.4 * u, fill: rgb("#5a5a34"), stroke: none)
      }
    }
    // 散布的环状小孔（约 30 个）
    for j in range(0, 34) {
      let px = 46 + calc.rem(j * 71, 288); let py = 600 + calc.rem(j * 43, 310)
      if ((px - 190) / 156) * ((px - 190) / 156) + ((py - 760) / 168) * ((py - 760) / 168) < 0.85 {
        draw.circle(P(px, py), radius: (7 + calc.rem(j, 3)) * u, fill: rgb("#ece8bc"), stroke: (paint: rgb("#8a8854"), thickness: 1.6pt))
        draw.circle(P(px, py), radius: (3 + calc.rem(j, 2)) * u, fill: rgb("#c8c48a"), stroke: none)
      }
    }
    // 细裂纹/凹缝
    curve(((80, 690), (130, 660), (210, 660), (290, 640)), th: 1.4pt, col: "#8a8854")
    curve(((70, 860), (150, 890), (240, 870), (306, 800)), th: 1.4pt, col: "#8a8854")
    T(64, 962, [外部结构], size: 16pt, weight: "bold")
  }

  // ══════════════ 2 腹面观 cyprid（顶部青绿圈）══════════════
  {
    T(398, 46, [2], size: 18pt, weight: "bold")
    draw.circle(P(525, 146), radius: 118 * u, fill: rgb("#f4fbfa"), stroke: (paint: teal, thickness: 3.8pt))
    // 甲壳（卵圆，淡褐）
    let cara = ((456, 146), (468, 104), (500, 82), (536, 78), (570, 92), (592, 124), (598, 166), (590, 206), (566, 230), (530, 238), (492, 228), (466, 200), (452, 172))
    blob(cara, rgb("#d8bc98"), rgb("#5a4630"), 2.0pt, n: 12)
    blob(((480, 130), (496, 100), (528, 90), (560, 102), (578, 136), (578, 176), (560, 206), (530, 216), (500, 206), (480, 180)), rgb("#ecd4b0"), rgb("#ecd4b000"), 0.2pt, n: 10)
    // 中轴（闭合线）
    curve(((524, 80), (524, 150), (524, 236)), th: 1.6pt, col: "#7a6448")
    // 对称附肢：第一触角（前，短，向前内侧弯，端部具刚毛）
    for sgn in (-1, 1) {
      leg(((525 + sgn * 14, 96), (525 + sgn * 34, 72), (525 + sgn * 48, 78)), w: 7, col: "#e0c8a4", colD: "#5a4630")
      fan(525 + sgn * 48, 78, sgn * 12, -8, n: 4, len: 20, spread: 0.4, th: 1.3pt)
      // 第二触角（中，粗壮分节，向外弯下） + 长刚毛扇
      leg(((525 + sgn * 26, 112), (525 + sgn * 58, 120), (525 + sgn * 80, 146), (525 + sgn * 78, 176), (525 + sgn * 62, 196)), w: 9, col: "#d8b896", colD: "#5a4630")
      for j in range(0, 3) { fan(525 + sgn * 62, 196 + j * 2, sgn * 10, 8 + j, n: 4, len: 55, spread: 0.5, th: 1.3pt) }
      fan(525 + sgn * 80, 150, sgn * 10, 4, n: 4, len: 40, spread: 0.5, th: 1.3pt)
      // 胸足 3 对（内侧，短叶状，具刚毛）
      for k in range(0, 3) {
        let by = 150 + k * 26
        leg(((525 + sgn * 10, by), (525 + sgn * 26, by + 10), (525 + sgn * 34, by + 26)), w: 8, col: "#e0c8a4", colD: "#5a4630")
        fan(525 + sgn * 34, by + 26, sgn * 8, 10, n: 3, len: 26, spread: 0.4, th: 1.2pt)
      }
    }
    // 尾叉（底部小叉 + 长刚毛）
    for sgn in (-1, 1) {
      curve(((525 + sgn * 8, 230), (525 + sgn * 16, 252), (525 + sgn * 14, 268)), th: 3.2pt, col: "#5a4630", n: 6)
      fan(525 + sgn * 14, 258, sgn * 6, 12, n: 3, len: 30, spread: 0.4, th: 1.2pt)
    }
  }

  // ══════════════ 3 雌性 cyprid（右上，侧视楔形）══════════════
  {
    T(956, 146, [3], size: 18pt, weight: "bold")
    // 甲壳（楔形/双壳侧面，上缘圆滑，前尖后宽）
    let cara = ((930, 192), (952, 170), (1002, 160), (1060, 164), (1100, 190), (1116, 228), (1110, 258), (1086, 274), (1040, 268), (990, 252), (950, 228), (932, 210))
    blob(cara, rgb("#c8b49c"), rgb("#4a3a2a"), 2.2pt, n: 12)
    blob(((950, 190), (976, 174), (1024, 166), (1074, 172), (1100, 196), (1096, 222), (1060, 228), (1004, 218), (960, 206)), rgb("#e4d4bc"), rgb("#e4d4bcf0"), 0.2pt, n: 10)
    // 腹缘暗带与铰合线
    curve(((936, 214), (990, 244), (1050, 260), (1096, 266)), th: 9pt, col: "#b09c84", n: 10)
    curve(((956, 214), (1010, 238), (1074, 250)), th: 2.6pt, col: "#6a5844", n: 8)
    // 附肢（自腹缘垂下的分节足）
    leg(((986, 250), (976, 286), (960, 308), (946, 322)), w: 8, col: "#d8c0a0", colD: "#4a3a2a")
    leg(((1002, 256), (998, 296), (982, 322), (968, 336)), w: 8, col: "#d8c0a0", colD: "#4a3a2a")
    leg(((1016, 262), (1020, 300), (1012, 326), (998, 344)), w: 8, col: "#d8c0a0", colD: "#4a3a2a")
    leg(((964, 246), (944, 270), (924, 290), (906, 300)), w: 7, col: "#d8c0a0", colD: "#4a3a2a")
    // 刚毛扇（左侧与下方）
    for j in range(0, 6) { fan(944 + j * 10, 310 + j * 4, -10 + j * 2, 12, n: 3, len: 44, spread: 0.4, th: 1.3pt) }
    for j in range(0, 4) { fan(908, 296, -12, 4 + j * 2, n: 3, len: 40, spread: 0.4, th: 1.3pt) }
    T(1152, 284, [♀腺介幼虫], size: 13pt)
  }

  // ══════════════ 5 雄性 cyprid（中部，侧视卵形）══════════════
  {
    T(548, 440, [5], size: 18pt, weight: "bold")
    // 甲壳（大卵形，前端左下，后端右上）
    let cara = ((554, 490), (570, 458), (608, 442), (652, 444), (686, 466), (698, 502), (688, 534), (656, 548), (612, 544), (574, 522))
    blob(cara, rgb("#d8c0a0"), rgb("#4a3a28"), 2.2pt, n: 12)
    blob(((574, 480), (592, 458), (626, 450), (660, 456), (682, 480), (684, 510), (662, 528), (622, 524), (590, 510)), rgb("#eedcc0"), rgb("#eedcc0f0"), 0.2pt, n: 10)
    // 背侧 3 个暗斑
    for j in range(0, 3) { oval(592 + j * 22, 460 + j * 2, 6, 3.4, fill: rgb("#4a3a28"), sc: rgb("#4a3a28"), th: 0.5pt) }
    // 腹侧暗纹与附肢（右侧小足 + 下方带刚毛的足）
    curve(((576, 520), (614, 538), (656, 544), (686, 530)), th: 6pt, col: "#8a7458", n: 8)
    leg(((662, 520), (690, 508), (712, 500), (730, 486)), w: 8, col: "#d8c0a0", colD: "#4a3a28")
    leg(((654, 532), (686, 538), (706, 552), (714, 566)), w: 8, col: "#d8c0a0", colD: "#4a3a28")
    leg(((640, 540), (668, 566), (682, 590), (678, 610)), w: 8, col: "#d8c0a0", colD: "#4a3a28")
    // 刚毛扇（向左下与向右下）
    for j in range(0, 5) { fan(566 + j * 10, 528 + j * 4, -10 + j * 2, 10, n: 3, len: 40, spread: 0.4, th: 1.3pt) }
    for j in range(0, 7) { fan(670 + j * 4, 596 - j * 2, -2 + j * 3, 14, n: 3, len: 52, spread: 0.35, th: 1.3pt) }
    // 眼点（腹面小星状）
    oval(616, 502, 5, 4, fill: rgb("#2a2018"), sc: rgb("#2a2018"), th: 0.5pt)
    T(842, 512, [♂腺介幼虫], size: 13pt)
  }

  // ══════════════ 4 宿主体内包囊（右下蓝圈）══════════════
  {
    T(928, 714, [4], size: 18pt, weight: "bold")
    draw.circle(P(1050, 866), radius: 142 * u, fill: rgb("#f6f7f2"), stroke: (paint: blue, thickness: 4.2pt))
    // 宿主组织剖面（褐色，顶部有刺）
    let hostp = ((926, 860), (938, 804), (982, 766), (1040, 752), (1108, 754), (1164, 778), (1194, 826), (1196, 884), (1180, 940), (1136, 978), (1080, 998), (1018, 994), (964, 964), (934, 916))
    // 顶部刺缘
    fringe(((936, 824), (950, 792), (988, 762), (1040, 746), (1100, 748), (1152, 770), (1184, 812)), len: 22, side: -1, n: 26)
    blob(hostp, rgb("#5c4028"), rgb("#2a1c10"), 2.2pt, n: 12)
    // 浅色带（弧形组织）
    curve(((940, 880), (956, 836), (994, 800), (1050, 782), (1112, 786), (1160, 810), (1186, 848)), th: 30pt, col: "#b8a898", n: 12)
    curve(((940, 880), (956, 836), (994, 800), (1050, 782), (1112, 786), (1160, 810), (1186, 848)), th: 22pt, col: "#8a7c6c", n: 12)
    // 橙色颗粒团（右上、右下）
    oval(1122, 852, 34, 24, fill: rgb("#d87c3c"), sc: rgb("#7a3a14"), th: 1.8pt)
    grain(1122, 852, 26, 18, 26, rgb("#f0a050"), r: 2.0)
    oval(1092, 950, 30, 22, fill: rgb("#d87c3c"), sc: rgb("#7a3a14"), th: 1.8pt)
    grain(1092, 950, 22, 16, 22, rgb("#f0a050"), r: 2.0)
    // 绿色镰状带（右下）
    curve(((1040, 936), (1058, 958), (1066, 984)), th: 10pt, col: "#2a5a3a", n: 6)
    // 粉色小圈（包囊内幼体）
    draw.circle(P(1012, 870), radius: 62 * u, fill: rgb("#e4d8b8"), stroke: (paint: rgb("#e87a7a"), thickness: 4.0pt))
    oval(1012, 870, 52, 46, fill: rgb("#e8e0c0"), sc: rgb("#4a4a30"), th: 1.8pt)
    grain(1012, 870, 44, 38, 36, rgb("#d8c050"), r: 4.2)
    grain(1012, 870, 38, 32, 18, rgb("#9ab050"), r: 3.0)
    // 小幼体（圈右半，淡粉色）
    blob(((1030, 846), (1052, 842), (1062, 856), (1058, 876), (1066, 890), (1048, 896), (1030, 884), (1024, 864)), rgb("#e8c4a8"), rgb("#6a4028"), 1.6pt, n: 8)
    oval(1044, 856, 4, 3, fill: rgb("#2a1c14"), sc: rgb("#2a1c14"), th: 0.4pt)
    T(948, 770, [?], size: 24pt, weight: "bold")
  }

  // ══════════════ 6 成体♀（下方红圈，内部解剖缩小）══════════════
  {
    T(448, 760, [6], size: 18pt, weight: "bold")
    T(752, 888, [♀], size: 17pt)
    draw.circle(P(596, 896), radius: 180 * u, fill: rgb("#fdf6f4"), stroke: (paint: redc, thickness: 4.0pt))
    // 背甲（半透明灰褐，左侧锯齿缘）
    let cara = ((470, 880), (478, 820), (516, 776), (572, 752), (636, 750), (692, 772), (728, 812), (742, 862), (730, 912), (696, 952), (644, 974), (584, 978), (530, 960), (490, 928))
    blob(cara, rgb("#c4b4ac"), rgb("#3a2c26"), 2.2pt, n: 12)
    blob(((492, 862), (502, 810), (538, 778), (592, 762), (646, 764), (694, 786), (718, 824), (724, 866), (708, 906), (676, 938), (628, 954), (576, 954), (532, 936), (500, 904)), rgb("#dcccC4"), rgb("#dcccc400"), 0.2pt, n: 10)
    // 左缘锯齿
    for j in range(0, 9) {
      let t = j / 8
      let px = 476 + 22 * calc.sin(t * 3.14); let py = 826 + t * 116
      oval(px, py, 8, 9, fill: rgb("#a89088"), sc: rgb("#3a2c26"), th: 1.2pt)
    }
    // 红褐内缘带
    curve(((498, 810), (492, 856), (504, 904), (528, 936)), th: 9pt, col: "#a84a30", n: 8)
    // 胚胎（右上，黄色球群）
    for rr in range(0, 7) {
      for cc in range(0, 7) {
        let j = rr * 7 + cc
        let px = 570 + cc * 21 + calc.rem(rr, 2) * 9 + calc.rem(j * 7, 9) - 4
        let py = 772 + rr * 19 + calc.rem(cc * 5 + rr, 9) - 4
        if ((px - 646) / 72) * ((px - 646) / 72) + ((py - 836) / 68) * ((py - 836) / 68) < 0.9 {
          draw.circle(P(px, py), radius: 9 * u, fill: rgb("#e6d870"), stroke: (paint: rgb("#a89838"), thickness: 1.2pt))
        }
      }
    }
    // 眼
    oval(566, 824, 20, 20, fill: rgb("#0e0c0a"), sc: rgb("#0e0c0a"), th: 0.6pt)
    draw.circle(P(558, 816), radius: 5 * u, fill: rgb("#e8e8e8"), stroke: none)
    // 躯干叶 t1–t6（弧形排列）
    for k in range(0, 6) {
      let a = (196 + k * 14) * 1deg
      let cx = 566 + 52 * calc.cos(a); let cy = 852 + 62 * calc.sin(a)
      let rx = 26 - k * 1.5; let ry = 40 - k * 2
      let pts = ()
      for t in range(0, 14) {
        let q = t / 14 * 6.2832
        let ex = rx * calc.cos(q); let ey = ry * calc.sin(q)
        let dd = (68 + k * 8) * 1deg
        pts.push((cx + ex * calc.cos(dd) - ey * calc.sin(dd), cy + ex * calc.sin(dd) + ey * calc.cos(dd)))
      }
      blob(pts, rgb("#d8a684"), rgb("#5a3a26"), 1.8pt, n: 6)
    }
    // 胸足（肢基伸出的细足 + 刚毛）
    for k in range(0, 6) {
      let a = (200 + k * 13) * 1deg
      let bx = 596 + 50 * calc.cos(a) + k * 8; let by = 884 + 44 * calc.sin(a) + k * 4
      leg(((bx, by), (bx + 14, by + 22), (bx + 20, by + 44)), w: 6, col: "#d8a684", colD: "#5a3a26")
      fan(bx + 20, by + 42, 2, 14, n: 3, len: 22, spread: 0.4, th: 1.1pt)
    }
    // 腹部（分节，向右下弯）+ 尾叉
    let segc = ((644, 934), (660, 954), (664, 978), (672, 1002), (696, 1010), (722, 1000))
    for k in range(0, 5) {
      let a = segc.at(k); let b = segc.at(k + 1)
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#5a3a26"), thickness: 24pt))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#d8a684"), thickness: 19pt))
      draw.circle(P(a.at(0), a.at(1)), radius: 11 * u, fill: rgb("#d8a684"), stroke: (paint: rgb("#5a3a26"), thickness: 1.2pt))
    }
    for sgn in (-1, 1) {
      curve(((722, 1000), (742, 1004 + sgn * 8), (760, 996 + sgn * 16)), th: 3.4pt, col: "#5a3a26", n: 6)
      fan(742, 1002 + sgn * 8, 10, sgn * 6 - 2, n: 3, len: 22, spread: 0.4, th: 1.1pt)
    }
    // 口锥与卵巢（缩小）
    blob(((628, 912), (668, 920), (702, 934), (694, 948), (654, 944), (624, 930)), rgb("#d8a684"), rgb("#5a3a26"), 1.6pt, n: 8)
  }

  // ══════════════ 粗箭头（生活史路径）══════════════
  {
    // 2 →(红) 3（顶弧向右）
    arrow(((704, 42), (780, 36), (850, 62), (900, 104)), redc, th: 15pt, scale: 2.3)
    // 2 →(红) 5（向下）
    arrow(((690, 216), (712, 300), (738, 380), (752, 442)), redc, th: 15pt, scale: 2.3)
    // 2 →(青绿) 1蓝圈
    arrow(((398, 172), (330, 226), (264, 282), (210, 322)), teal, th: 12pt, scale: 1.9)
    // 3 →(青绿) 4（向下）
    arrow(((1208, 404), (1220, 500), (1216, 590), (1196, 664)), teal, th: 14pt, scale: 2.2)
    // 5 →(青绿) 4（右下）
    arrow(((722, 592), (780, 656), (842, 704), (892, 736)), teal, th: 15pt, scale: 2.3)
    // 4 →(红) 6（向左）
    arrow(((1020, 872), (946, 888), (872, 898), (790, 900)), redc, th: 12pt, scale: 2.0)
    // 4 →(青绿) 6（底弧向左）
    arrow(((902, 1040), (840, 1058), (784, 1058), (730, 1044)), teal, th: 15pt, scale: 2.3)
  }
})
