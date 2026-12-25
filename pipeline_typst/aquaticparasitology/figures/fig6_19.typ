// ── 图 6.19 寄生甲壳类（拟寄生于鱼类/甲壳类的等足—端足类复合生活史）
// 1 附着于成体触角上的幼体；中央成体（带两对卵囊与长尾叉）；2 幼雄（Juv. ♂）、
// 3 幼雌（Juv. ♀）红圈放大；4 自由生活的雄体、5 带卵雌体；6 卵囊（附幼体）、
// 7 含卵的大卵囊；8 自由生活阶段；标注 "naupilus ?"。原图 1250×1065。
#set page(width: 15.1cm, height: 12.954cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1065
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.354cm), fill: white, stroke: none)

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
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let arrow(pts, col, th: 9pt, scale: 1.8, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#ec6a66")
  let edge = rgb("#3a2e22")

  // ── 小型等足/端足幼体（7 节 + 6 对足 + 触角）────────────────────
  let louse(cx, cy, deg, s, col, colD, longLegs: 1.0) = {
    let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, deg)
    // 6 对步足（细长、分节）
    for k in range(0, 6) {
      let yy = -40 + k * 16
      for sgn in (-1, 1) {
        let a = pt(sgn * 20, yy); let b = pt(sgn * (40 + k * 1), yy - 6); let c = pt(sgn * (50 + k * 2), yy + 12 * longLegs); let d = pt(sgn * (44 + k * 2), yy + 30 * longLegs)
        for (p, q) in ((a, b), (b, c), (c, d)) {
          draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(colD), thickness: 3.4pt * s + 1.6pt))
          draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(col), thickness: 3.4pt * s))
        }
      }
    }
    // 体节
    for k in range(0, 7) {
      let yy = -52 + k * 15
      let hw = 22 + 6 * calc.sin((k + 0.5) / 7 * 3.14)
      blob((pt(-hw, yy), pt(0, yy - 6), pt(hw, yy), pt(hw - 2, yy + 14), pt(0, yy + 18), pt(-hw + 2, yy + 14)), col, colD, 1.4pt * s, n: 6)
    }
    // 头 + 眼 + 触角
    let hc = pt(0, -66)
    draw.circle(P(hc.at(0), hc.at(1)), radius: 16 * s * u, fill: C(col), stroke: (paint: C(colD), thickness: 1.4pt * s))
    for sgn in (-1, 1) {
      let e = pt(sgn * 8, -68)
      draw.circle(P(e.at(0), e.at(1)), radius: 4.6 * s * u, fill: C(colD), stroke: none)
      curve((pt(sgn * 10, -78), pt(sgn * 24, -96), pt(sgn * 26, -116)), th: 2.6pt * s, col: colD, n: 5)
    }
    // 尾叉
    for sgn in (-1, 1) { curve((pt(sgn * 8, 56), pt(sgn * 18, 76), pt(sgn * 14, 94)), th: 2.2pt * s, col: colD, n: 5) }
  }

  // ══════════════ 中央成体（带长触角、卵囊与尾叉）══════════════
  {
    let br = rgb("#c89a7a"); let brL = rgb("#d8b090"); let brD = rgb("#6a4a36")
    // 长触角（左右两条，多节 + 刚毛；先画，位于上层）
    for sgn in (0, 1) {
      let s = if sgn == 0 { -1 } else { 1 }
      let pts = ((594, 84), (560, 62), (510, 44), (455, 40), (410, 52), (370, 72), (340, 96))
      let pp = if s == 1 { pts.map(q => (1256 - q.at(0), q.at(1) - 2)) } else { pts }
      for i in range(0, pp.len() - 1) {
        let a = pp.at(i); let b = pp.at(i + 1)
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(brD), thickness: 13pt))
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(brL), thickness: 9pt))
        draw.circle(P(a.at(0), a.at(1)), radius: 8 * u, fill: rgb("#d0aa8a"), stroke: (paint: C(brD), thickness: 1.4pt))
        // 小节上刚毛
        for j in range(0, 3) { line(a.at(0) + (b.at(0) - a.at(0)) * (0.3 + j * 0.25), a.at(1) + (b.at(1) - a.at(1)) * (0.3 + j * 0.25), a.at(0) + (b.at(0) - a.at(0)) * (0.3 + j * 0.25) + 2, a.at(1) + (b.at(1) - a.at(1)) * (0.3 + j * 0.25) - 14, th: 1.8pt, col: brD) }
      }
    }
    // 尾叉（两条长桨状刺，自腹末向下 + 侧生刚毛）
    for (sgn, dx, dy) in ((-1, -70, 150), (1, 56, 150)) {
      blob(((628 + sgn * 14, 548), (628 + sgn * 26, 560), (628 + dx, 548 + dy), (628 + dx - 8, 548 + dy + 12), (628 + sgn * 8, 596)), rgb("#b89474"), brD, 1.6pt, n: 6)
      for j in range(0, 5) { let t = 0.25 + j * 0.14; line(628 + sgn * 14 + dx * t, 560 + dy * t, 628 + sgn * 14 + dx * t - 14, 560 + dy * t + 8, th: 1.4pt, col: brD) }
    }
    for sgn in (-1, 1) {
      curve(((628 + sgn * 30, 556), (628 + sgn * 62, 580), (628 + sgn * 74, 630)), th: 4.6pt, col: brD, n: 6)
      curve(((628 + sgn * 30, 556), (628 + sgn * 62, 580), (628 + sgn * 74, 630)), th: 2.6pt, col: brL, n: 6)
    }
    // 腹部（下端分节，窄）
    for k in range(0, 5) {
      let yy = 380 + k * 38
      blob(((584 + k * 4, yy), (600 + k * 3, yy - 10), (656 - k * 3, yy - 10), (672 - k * 4, yy), (660 - k * 4, yy + 30), (628, yy + 36), (596 + k * 4, yy + 30)), rgb("#c69878"), brD, 1.8pt, n: 8)
      curve(((600 + k * 4, yy + 8), (628, yy + 14), (656 - k * 4, yy + 8)), th: 1.2pt, col: "#8a6248")
    }
    // 躯干（宽卵形，头端窄，后端收）
    let body = ((628, 30), (668, 36), (704, 68), (724, 120), (732, 190), (728, 260), (712, 320), (690, 366), (668, 388), (628, 396), (588, 388), (566, 366), (544, 320), (528, 260), (524, 190), (532, 120), (552, 68), (588, 36))
    blob(body, br, brD, 2.2pt, n: 12)
    // 躯干明暗（中央亮、边缘暗、上端深色头区）
    blob(((628, 46), (664, 56), (696, 88), (712, 140), (714, 200), (700, 270), (676, 330), (650, 350), (628, 352), (606, 350), (580, 330), (556, 270), (542, 200), (544, 140), (560, 88), (592, 56)), rgb("#dcb69a"), rgb("#dcb69a00"), 0.2pt, n: 10)
    blob(((628, 32), (664, 40), (690, 62), (682, 92), (650, 80), (628, 76), (606, 80), (574, 92), (566, 62), (592, 40)), rgb("#9a6a50"), rgb("#9a6a5000"), 0.2pt, n: 8)
    // 体节横线（多道）
    for yy in (110, 150, 190, 232, 274, 312, 346) {
      curve(((628 - (206 - yy * 0.4) * 0.0 - 78 + (yy - 110) * 0.24, yy), (628, yy + 10), (628 + 78 - (yy - 110) * 0.24, yy)), th: 1.4pt, col: "#8a6248")
    }
    // 头端黑色眼点（顶部小凹）
    blob(((614, 36), (628, 28), (642, 36), (636, 52), (620, 52)), rgb("#1a1410"), rgb("#1a1410"), 0pt, n: 6)
    // 卵囊（两串，每串 7–8 枚球状卵，以细柄连于体侧）
    for (cgx, cgy, sgn) in ((598, 430, -1), (716, 420, 1)) {
      line(628 + sgn * 50, 388, cgx, cgy - 6, th: 3.4pt, col: brD)
      let balls = ((0, -30), (-30, -18), (28, -14), (-44, 10), (0, 4), (44, 16), (-24, 38), (26, 40))
      for b in balls {
        draw.circle(P(cgx + b.at(0), cgy + b.at(1)), radius: 24 * u, fill: rgb("#c0a880"), stroke: (paint: rgb("#5a4a34"), thickness: 1.8pt))
        draw.circle(P(cgx + b.at(0) - 6, cgy + b.at(1) - 7), radius: 12 * u, fill: rgb("#d8c4a088"), stroke: none)
      }
    }
    // 触角小圈（红色 ×2、青色 ×2）与连接线
    draw.circle(P(492, 104), radius: 42 * u, fill: none, stroke: (paint: redc, thickness: 3.4pt))
    draw.line(P(456, 134), P(246, 150), stroke: (paint: redc, thickness: 3.0pt))
    draw.circle(P(432, 250), radius: 46 * u, fill: none, stroke: (paint: redc, thickness: 3.4pt))
    draw.line(P(412, 296), P(396, 356), stroke: (paint: redc, thickness: 3.0pt))
    draw.circle(P(796, 142), radius: 38 * u, fill: none, stroke: (paint: teal, thickness: 3.4pt))
    draw.line(P(834, 142), P(924, 152), stroke: (paint: teal, thickness: 3.0pt))
    draw.circle(P(738, 316), radius: 38 * u, fill: none, stroke: (paint: teal, thickness: 3.4pt))
    // 圈内的小幼体（位于触角上的附着阶段）
    louse(492, 104, 20, 0.42, rgb("#d8c4a4"), rgb("#6a5440"), longLegs: 0.8)
    louse(432, 250, -15, 0.46, rgb("#d8c4a4"), rgb("#6a5440"), longLegs: 0.8)
    louse(796, 142, 10, 0.40, rgb("#d8c4a4"), rgb("#6a5440"), longLegs: 0.8)
    louse(738, 316, 160, 0.40, rgb("#d8c4a4"), rgb("#6a5440"), longLegs: 0.8)
  }

  // ══════════════ 1 顶部小幼体 ══════════════
  {
    T(488, 16, [1], size: 15pt, weight: "bold")
    // 小幼体（卵形 + 3 对短附肢）
    blob(((462, 44), (484, 34), (510, 40), (522, 56), (510, 72), (482, 76), (460, 64)), rgb("#d8c4a4"), edge, 1.6pt)
    draw.circle(P(480, 48), radius: 4 * u, fill: rgb("#2a1c14"), stroke: none)
    for j in range(0, 3) {
      for sgn in (-1, 1) { line(488 + sgn * 16, 50 + j * 8, 492 + sgn * 30, 44 + j * 10, th: 2.4pt, col: edge); line(492 + sgn * 30, 44 + j * 10, 498 + sgn * 38, 58 + j * 10, th: 2.0pt, col: edge) }
    }
    line(462, 50, 442, 42, th: 2.4pt, col: edge); line(462, 58, 440, 62, th: 2.4pt, col: edge)
  }

  // ══════════════ 2 幼雄（Juv. ♂，左红圈）══════════════
  {
    T(18, 48, [2], size: 16pt, weight: "bold")
    draw.circle(P(128, 186), radius: 130 * u, fill: rgb("#fbf6f4"), stroke: (paint: redc, thickness: 3.8pt))
    // 大幼体（豆荚/新月形，半透明灰褐，内见体节与附肢）
    blob(((32, 108), (70, 96), (118, 108), (160, 138), (190, 180), (198, 218), (182, 244), (150, 240), (128, 214), (112, 268), (84, 300), (52, 302), (34, 270), (28, 210), (24, 150)), rgb("#d4c0ac"), rgb("#5a4a3a"), 2.0pt)
    // 内部分节与器官
    for j in range(0, 7) { curve(((44 + j * 6, 120 + j * 18), (74 + j * 6, 130 + j * 18), (100 + j * 5, 160 + j * 16)), th: 1.4pt, col: "#6a5a48", n: 5) }
    // 前端附肢簇（小触角与口器）
    for j in range(0, 6) { line(42 + j * 8, 104, 32 + j * 8, 84, th: 2.6pt, col: "#4a3a2a"); line(32 + j * 8, 84, 24 + j * 8, 74, th: 2.0pt, col: "#4a3a2a") }
    // 一侧羽状附肢
    for j in range(0, 5) { curve(((150 + j * 2, 150 + j * 12), (182 + j * 2, 156 + j * 12), (200 + j * 2, 176 + j * 12)), th: 2.4pt, col: "#4a3a2a", n: 5) }
    for j in range(0, 8) { line(190, 160 + j * 8, 206, 164 + j * 8, th: 1.2pt, col: "#4a3a2a") }
    // 幼雄（小等足类，位于右上）
    louse(212, 122, 24, 0.62, rgb("#d8bc98"), rgb("#5a4030"), longLegs: 0.9)
    T(300, 220, [幼体♂], size: 13pt)
  }

  // ══════════════ 3 幼雌（Juv. ♀，左中红圈）══════════════
  {
    T(196, 362, [3], size: 16pt, weight: "bold")
    draw.circle(P(350, 480), radius: 126 * u, fill: rgb("#fbf6f4"), stroke: (paint: redc, thickness: 3.8pt))
    // 大幼体（长卵形，灰色，内部深灰消化道）
    blob(((242, 400), (270, 382), (306, 388), (338, 412), (356, 452), (360, 500), (350, 540), (326, 566), (292, 576), (262, 566), (244, 538), (238, 490), (236, 440)), rgb("#c8c0b8"), rgb("#4a423a"), 2.0pt)
    blob(((270, 402), (300, 400), (322, 430), (330, 480), (326, 526), (306, 550), (280, 548), (262, 520), (256, 470), (258, 430)), rgb("#8a8078"), rgb("#4a423a"), 1.4pt)
    // 前端尖突（头端）
    blob(((332, 390), (360, 372), (378, 384), (362, 404), (346, 410)), rgb("#d8c4a8"), rgb("#4a3a2a"), 1.6pt, n: 6)
    // 右侧幼雌小等足（分节明显，带长刚毛）
    louse(396, 404, 10, 0.62, rgb("#d8bc98"), rgb("#5a4030"), longLegs: 1.0)
    T(335, 470, [幼体♀], size: 13pt)
  }

  // ══════════════ 4 自由生活雄体（左下，弯曲端足类）══════════════
  {
    T(12, 648, [4], size: 16pt, weight: "bold")
    T(158, 690, [♂], size: 20pt)
    let col = rgb("#d8ccb8"); let colD = rgb("#5a4e3a")
    let spine = ((52, 702), (78, 706), (104, 720), (128, 744), (142, 776), (142, 812), (130, 844), (112, 868))
    // 羽状游泳足（自腹侧垂下，细长刚毛束）
    for j in range(0, 6) {
      let bx = 58 + j * 14; let by = 714 + j * 22
      for k in range(0, 4) {
        let ox = bx + k * 6 - 8
        curve(((bx, by), (ox + 2, by + 60), (ox - 6 + k * 2, by + 136 + calc.rem(j + k, 3) * 26)), th: 1.2pt, col: rgb("#6a5e4a"), n: 8)
      }
      curve(((bx, by), (bx + 2, by + 36), (bx - 4, by + 70)), th: 3.6pt, col: colD, n: 5)
      curve(((bx, by), (bx + 2, by + 36), (bx - 4, by + 70)), th: 2.0pt, col: col, n: 5)
    }
    // 7 节体（沿拱形排列的圆角甲板）
    for i in range(0, spine.len() - 1) {
      let a = spine.at(i); let b = spine.at(i + 1)
      let mx = (a.at(0) + b.at(0)) / 2; let my = (a.at(1) + b.at(1)) / 2
      let dx = b.at(0) - a.at(0); let dy = b.at(1) - a.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / L; let ny = dx / L
      let c1 = (mx - nx * 15, my - ny * 15); let c2 = (mx + nx * 15, my + ny * 15)
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C(colD), thickness: 30pt))
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C(col), thickness: 25pt))
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C("#f4ecd490"), thickness: 8pt))
    }
    // 头端 + 触角 + 眼
    blob(((22, 700), (34, 676), (62, 670), (84, 686), (80, 712), (56, 724), (28, 716)), rgb("#e0d4c0"), colD, 1.8pt)
    for (ex, ey) in ((18, 640), (40, 632), (6, 660)) {
      curve(((44, 682), (32, 664), (24, 650), (ex, ey)), th: 4.6pt, col: colD, n: 7)
      curve(((44, 682), (32, 664), (24, 650), (ex, ey)), th: 2.6pt, col: col, n: 7)
    }
    draw.circle(P(50, 688), radius: 5 * u, fill: rgb("#2a241c"), stroke: none)
    for sgn in (-1, 1) { curve(((112, 868), (112 + sgn * 16, 892), (112 + sgn * 10, 916)), th: 3.4pt, col: colD, n: 5) }
  }

  // ══════════════ 5 带卵雌体（左下中）══════════════
  {
    T(256, 892, [5], size: 16pt, weight: "bold")
    T(382, 944, [♀], size: 20pt)
    let col = rgb("#d8ccb8"); let colD = rgb("#5a4e3a")
    // 头部（右上）+ 触角
    blob(((360, 828), (386, 814), (416, 824), (422, 850), (404, 868), (374, 864), (356, 848)), rgb("#e0d4c0"), colD, 1.8pt)
    curve(((404, 824), (428, 808), (450, 800)), th: 4.4pt, col: colD, n: 6)
    curve(((404, 824), (428, 808), (450, 800)), th: 2.4pt, col: col, n: 6)
    // 身体（长卵形，略弯）
    let body = ((308, 850), (340, 836), (376, 848), (398, 884), (404, 936), (392, 992), (362, 1034), (322, 1050), (286, 1038), (268, 1000), (264, 950), (278, 892))
    blob(body, rgb("#d4c4ac"), colD, 2.0pt)
    // 黄色卵块（体内，8 粒明显卵）
    for (ex, ey, rx, ry, ang) in ((318, 878, 16, 20, 20), (350, 882, 16, 22, -10), (330, 920, 18, 22, 15), (364, 928, 16, 20, -20), (310, 962, 16, 20, 10), (346, 968, 18, 22, 0), (372, 986, 15, 18, 20), (326, 1006, 16, 18, 0)) {
      let p = rot((ex, ey), ex, ey, ang)
      draw.circle(P(ex, ey), radius: (rx * u, ry * u), fill: rgb("#d8a850"), stroke: (paint: rgb("#7a5a28"), thickness: 1.6pt))
      draw.circle(P(ex - 5, ey - 6), radius: 7 * u, fill: rgb("#e8c070"), stroke: none)
      draw.circle(P(ex + 5, ey + 5), radius: 4 * u, fill: rgb("#b0803a"), stroke: none)
    }
    // 胸足（下方，4 对，分节、细长）
    for j in range(0, 4) {
      let bx = 288 + j * 26; let by = 1020 + j * 4
      curve(((bx, by), (bx - 8, by + 34), (bx - 30, by + 50)), th: 7pt, col: colD, n: 6)
      curve(((bx, by), (bx - 8, by + 34), (bx - 30, by + 50)), th: 4pt, col: col, n: 6)
      curve(((bx - 30, by + 50), (bx - 42, by + 76), (bx - 64, by + 84)), th: 5pt, col: colD, n: 6)
      curve(((bx - 30, by + 50), (bx - 42, by + 76), (bx - 64, by + 84)), th: 2.6pt, col: col, n: 6)
    }
    for j in range(0, 4) { line(268 - j * 8, 1020 + j * 8, 256 - j * 8, 1040 + j * 8, th: 2.0pt, col: colD) }
  }

  // ══════════════ 6 卵囊（右上青绿圈）══════════════
  {
    T(912, 116, [6], size: 16pt, weight: "bold")
    draw.circle(P(1090, 212), radius: 164 * u, fill: rgb("#f4fbfa"), stroke: (paint: teal, thickness: 3.8pt))
    // 卵囊（大卵形，淡黄褐，内部细颗粒）
    blob(((1002, 124), (1054, 104), (1118, 108), (1174, 144), (1210, 206), (1216, 276), (1190, 334), (1136, 366), (1074, 372), (1020, 352), (984, 306), (974, 244), (980, 178)), rgb("#d8c088"), rgb("#5a4a2a"), 2.0pt)
    // 表面细点纹理
    for j in range(0, 110) {
      let px = 1000 + calc.rem(j * 47, 190); let py = 124 + calc.rem(j * 29, 220)
      draw.circle(P(px, py), radius: 1.8 * u, fill: rgb("#9a8250"), stroke: none)
    }
    // 内部淡黄卵区
    blob(((1040, 160), (1086, 142), (1134, 160), (1164, 204), (1172, 260), (1150, 310), (1106, 334), (1058, 326), (1024, 290), (1014, 236), (1018, 190)), rgb("#e8d68c80"), rgb("#e8d68c00"), 0.2pt, n: 8)
    // 顶端附着器（钩状/柄）
    blob(((1024, 100), (1044, 88), (1072, 94), (1084, 112), (1070, 126), (1042, 128), (1022, 118)), rgb("#c8a878"), rgb("#4a3a22"), 1.8pt, n: 6)
    curve(((1026, 104), (1010, 96), (1002, 110), (1012, 124)), th: 5pt, col: "#4a3a22", n: 6)
    // 左侧幼体（小等足）
    louse(982, 202, 18, 0.72, rgb("#d8bc98"), rgb("#5a4030"), longLegs: 0.9)
  }

  // ══════════════ 7 含卵大卵囊（右中青绿圈）══════════════
  {
    T(830, 432, [7], size: 16pt, weight: "bold")
    draw.circle(P(944, 656), radius: 212 * u, fill: rgb("#f4fbfa"), stroke: (paint: teal, thickness: 3.8pt))
    // 附着柄（螺旋状细管，自左上垂下连至囊顶）
    curve(((852, 452), (878, 486), (884, 516), (902, 536), (922, 522), (912, 548), (890, 566), (874, 590)), th: 8pt, col: "#4a3a22", n: 10)
    curve(((852, 452), (878, 486), (884, 516), (902, 536), (922, 522), (912, 548), (890, 566), (874, 590)), th: 4.6pt, col: "#d8bc98", n: 10)
    blob(((832, 470), (848, 452), (870, 444), (884, 454), (880, 476), (860, 488), (838, 488)), rgb("#c8a878"), rgb("#4a3a22"), 1.8pt, n: 6)
    // 大卵囊（袋状，乳白半透明）
    blob(((868, 566), (920, 540), (984, 546), (1044, 580), (1090, 636), (1114, 704), (1112, 770), (1084, 824), (1034, 856), (974, 866), (914, 854), (864, 822), (834, 772), (820, 706), (832, 636)), rgb("#e8dcc4"), rgb("#4a3a22"), 2.2pt)
    // 囊内大量黄色卵（约 45 枚，铺满囊腔）
    for rr in range(0, 7) {
      for cc in range(0, 8) {
        let j = rr * 8 + cc
        let px = 884 + cc * 27 + calc.rem(rr, 2) * 13 + calc.rem(j * 7, 9) - 4
        let py = 606 + rr * 34 + calc.rem(cc * 5 + rr, 11) - 5
        if ((px - 966) / 128) * ((px - 966) / 128) + ((py - 722) / 122) * ((py - 722) / 122) < 0.86 {
          let r = 13 + calc.rem(j, 4) * 1.2
          draw.circle(P(px, py), radius: (r * 1.08 * u, r * 0.92 * u), fill: if calc.rem(j, 3) == 0 { rgb("#e0b048") } else if calc.rem(j, 3) == 1 { rgb("#d8a040") } else { rgb("#e8bc60") }, stroke: (paint: rgb("#8a6228"), thickness: 1.4pt))
          draw.circle(P(px - 4, py - 4), radius: r * 0.32 * u, fill: rgb("#f4dc98"), stroke: none)
        }
      }
    }
    // 囊壁高光
    curve(((860, 610), (840, 690), (850, 780), (890, 830)), th: 3.0pt, col: "#f8f2e490", n: 8)
  }

  // ══════════════ 8 自由生活阶段（右下）══════════════
  {
    T(710, 936, [8], size: 16pt, weight: "bold")
    let col = rgb("#c8b49c"); let colD = rgb("#4a3a2c")
    // 头胸甲（卵圆盾，左上端）
    blob(((756, 950), (784, 928), (820, 930), (846, 950), (852, 982), (834, 1004), (796, 1010), (764, 998), (748, 972)), rgb("#d8c4ac"), colD, 1.9pt)
    // 头顶触角
    curve(((770, 938), (752, 922), (744, 908)), th: 4.6pt, col: colD, n: 6)
    curve(((770, 938), (752, 922), (744, 908)), th: 2.4pt, col: "#d8c4ac", n: 6)
    curve(((786, 930), (778, 910), (782, 894)), th: 4.2pt, col: colD, n: 6)
    draw.circle(P(792, 950), radius: 5 * u, fill: rgb("#2a2018"), stroke: none)
    // 分节躯干（向右下弯）
    for k in range(0, 6) {
      let a = (846 + k * 18, 984 + k * 14); let b = (858 + k * 17, 1002 + k * 14)
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(colD), thickness: 24pt))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: C(col), thickness: 19pt))
    }
    // 6 对步足（细长、带刚毛，向左下与右下）
    for k in range(0, 6) {
      let bx = 800 + k * 16; let by = 1006 + k * 12
      for sgn in (-1, 1) {
        curve(((bx, by), (bx + sgn * 20, by + 18), (bx + sgn * 26, by + 40)), th: 4.2pt, col: colD, n: 6)
        curve(((bx, by), (bx + sgn * 20, by + 18), (bx + sgn * 26, by + 40)), th: 2.4pt, col: col, n: 6)
        for j in range(0, 4) { line(bx + sgn * (22 + j), by + 26 + j * 4, bx + sgn * (32 + j * 2), by + 36 + j * 6, th: 1.4pt, col: colD) }
      }
    }
    // 尾叉
    for sgn in (-1, 1) { curve(((890, 1040), (906 + sgn * 8, 1050), (924 + sgn * 8, 1060)), th: 3.0pt, col: colD, n: 5) }
  }

  // ══════════════ 流程箭头与文字 ══════════════
  {
    // 顶部 1 → 2（红，向左弯）与 1 → 6（青绿，向右）
    arrow(((482, 24), (420, 20), (330, 34), (236, 62)), redc, th: 12pt, scale: 1.9)
    arrow(((800, 38), (900, 34), (972, 46), (1030, 74)), teal, th: 12pt, scale: 1.9)
    // 2 → 4（红，向下）
    arrow(((56, 318), (46, 400), (44, 500), (54, 610)), redc, th: 12pt, scale: 1.9)
    // 3 → 5（红，向下）
    arrow(((288, 614), (282, 680), (278, 744), (282, 800)), redc, th: 12pt, scale: 1.9)
    // 5 → "naupilus ?" 与 → 中央（红）
    arrow(((476, 1052), (496, 996), (512, 956), (520, 928)), redc, th: 11pt, scale: 1.8)
    arrow(((536, 806), (544, 780), (550, 760), (554, 742)), redc, th: 11pt, scale: 1.8)
    // 中央（下方）→ 8? 青绿向上箭头
    arrow(((650, 894), (650, 850), (650, 808), (654, 764)), teal, th: 11pt, scale: 1.8)
    // 6 → 7（青绿，向下）
    arrow(((1196, 390), (1210, 440), (1204, 486), (1186, 520)), teal, th: 12pt, scale: 1.9)
    // 7 → 8（青绿，左下）
    arrow(((1100, 876), (1060, 902), (1016, 920), (984, 938)), teal, th: 12pt, scale: 1.9)
    T(572, 880, [无节幼体？], size: 14pt, weight: "bold")
  }
})
