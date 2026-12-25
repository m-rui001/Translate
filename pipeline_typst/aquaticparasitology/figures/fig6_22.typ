// ── 图 6.22 寄生甲壳类（根头类/有柄类外形）整体解剖：头区（Cephalic region，
// 含外套 Mantle、卷曲的蔓足 Cirri、口 Mouth）与躯干（Trunk，含根状突 Rootlets、
// 柄部 Peduncle）。原图 1100×1183；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 16.194cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1100
#let H = 1183
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 12pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -15.594cm), fill: white, stroke: none)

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
  // 分节环纹（沿轴线画短弧线，模拟体节）
  let rings(x0, y0, x1, y1, n, w, col: "#6a5a4a", th: 1.2pt) = {
    let dx = x1 - x0; let dy = y1 - y0
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / L; let ny = dx / L
    for j in range(0, n) {
      let t = (j + 0.5) / n
      let cx = x0 + dx * t; let cy = y0 + dy * t
      let hw = w * (0.55 + 0.45 * calc.sin(t * 3.14))
      curve(((cx - nx * hw, cy - ny * hw), (cx + dx / L * 5, cy + dy / L * 5), (cx + nx * hw, cy + ny * hw)), th: th, col: col, n: 5)
    }
  }
  let edge = rgb("#2a1a20")

  // ══════════════ 左侧分区括号 ══════════════
  {
    let brace(x, y0, y1, cap: 26, th: 5.0pt) = {
      line(x, y0, x, y1, th: th); line(x - cap, y0, x + cap, y0, th: th); line(x - cap, y1, x + cap, y1, th: th)
    }
    brace(54, 14, 592)
    brace(54, 602, 1170)
  T(28, 300, [头区], size: 23pt, weight: "bold", ang: -90deg)
  T(22, 884, [躯干], size: 24pt, weight: "bold", ang: -90deg)
  }

  // ══════════════ 外套（深紫色叶片状，顶端尖，基部开口）══════════════
  {
    let mant = ((350, 34), (392, 10), (452, 8), (510, 34), (566, 100), (608, 186), (640, 280), (654, 372), (648, 456), (622, 524), (586, 566), (548, 588), (506, 586), (464, 576), (420, 570), (388, 548), (364, 504), (350, 440), (342, 360), (338, 280), (342, 210), (346, 140), (344, 80))
    blob(mant, rgb("#5a3a52"), rgb("#2a1a26"), 2.6pt, n: 12)
    // 外套内亮区（右半淡紫，模拟弧面高光）
    blob(((430, 40), (486, 34), (540, 66), (582, 132), (612, 220), (632, 310), (632, 400), (612, 468), (580, 520), (540, 548), (500, 556), (480, 520), (496, 440), (492, 340), (470, 240), (446, 150)), rgb("#7a5a74"), rgb("#7a5a7400"), 0.2pt, n: 10)
    // 左侧浅色内缘（一条淡紫弧带）
    curve(((356, 60), (352, 160), (350, 280), (356, 390), (372, 470), (398, 536)), th: 12pt, col: "#8a6a84", n: 10)
    curve(((356, 60), (352, 160), (350, 280), (356, 390), (372, 470), (398, 536)), th: 5pt, col: "#b89ab0", n: 10)
    // 基部粉红色组织（外套口两侧）
    blob(((392, 548), (430, 556), (452, 588), (438, 620), (404, 632), (386, 600), (382, 568)), rgb("#c08898"), rgb("#5a3a48"), 1.8pt, n: 8)
    blob(((548, 556), (588, 560), (596, 590), (582, 622), (552, 630), (534, 604), (534, 572)), rgb("#c08898"), rgb("#5a3a48"), 1.8pt, n: 8)
  }

  // ══════════════ 蔓足（外套腔内淡奶油色分节触手群）══════════════
  {
    let cream = rgb("#e8dcc8"); let creamL = rgb("#f6eee0"); let creamD = rgb("#6a5a48")
    // 主躯干（粗壮，上部弯钩，向下渐细）
    let trunkc = ((400, 150), (430, 132), (462, 144), (480, 186), (488, 240), (496, 300), (500, 360), (498, 420), (490, 470), (476, 512), (458, 544), (440, 560), (420, 550), (414, 520), (402, 470), (390, 400), (384, 330), (382, 260), (386, 200), (390, 168))
    blob(trunkc, cream, creamD, 2.4pt, n: 12)
    // 主躯干高光与环纹
    blob(((420, 168), (442, 156), (466, 172), (478, 230), (484, 310), (484, 390), (474, 450), (456, 500), (442, 520), (434, 470), (424, 390), (414, 310), (410, 240), (412, 196)), rgb("#f8f0e2"), rgb("#f8f0e200"), 0.2pt, n: 8)
    rings(436, 168, 456, 540, 22, 36, col: "#8a7a66", th: 1.3pt)
    rings(402, 190, 426, 470, 16, 22, col: "#8a7a66", th: 1.1pt)

    // 辅助触手（多条分节弯管，顶端卷曲）
    let arm(pts, w: 20) = {
      curve(pts, th: (w + 5) * 1pt, col: creamD, n: 10)
      curve(pts, th: w * 1pt, col: cream, n: 10)
      // 沿长度环纹
      let pp = cr(pts, closed: false, n: 10)
      let step = 3
      for i in range(2, pp.len() - 2, step: step) {
        let a = pp.at(i); let b = pp.at(i + 1)
        let dx = (b.at(0) - a.at(0)) / u; let dy = (b.at(1) - a.at(1)) / u
        let L = calc.sqrt(dx * dx + dy * dy)
        if L > 0.001 {
          let nx = -dy / L; let ny = dx / L
          let hw = w * 0.48
          draw.line((a.at(0) - nx * hw * u, a.at(1) - ny * hw * u), (a.at(0) + nx * hw * u, a.at(1) + ny * hw * u), stroke: (paint: C("#8a7a66"), thickness: 1.0pt))
        }
      }
    }
    // 左上弯出的粗指（顶弯向右）
    arm(((408, 210), (404, 176), (416, 148), (438, 138), (452, 152), (444, 176), (430, 190)), w: 24)
    // 右上三条向上弯的触手（长、末端卷曲）
    arm(((508, 312), (514, 254), (538, 198), (568, 168), (592, 180), (586, 208), (562, 220)), w: 20)
    arm(((530, 362), (548, 294), (578, 242), (610, 226), (624, 250), (606, 272), (584, 266)), w: 17)
    arm(((544, 420), (566, 362), (600, 316), (630, 306), (640, 332), (618, 350), (594, 342)), w: 16)
    // 中部卷曲的小触手（自躯干上端卷成螺旋）
    arm(((472, 250), (494, 236), (516, 244), (522, 264), (508, 276), (492, 268), (490, 252)), w: 15)
    // 向右下弯的一条长触手（末端钩状）
    arm(((512, 352), (534, 414), (560, 470), (590, 502), (606, 480), (594, 452)), w: 18)
    // 靠外套下缘的一条细指
    arm(((500, 450), (516, 490), (534, 520), (552, 536), (564, 524), (554, 508)), w: 13)
    // 口（Mouth）：基部右上的小圆突
    blob(((522, 500), (540, 486), (562, 492), (574, 512), (566, 534), (544, 540), (522, 528), (514, 514)), rgb("#e0cdb8"), rgb("#3a2a22"), 2.0pt, n: 8)
    oval(548, 510, 9, 8, fill: rgb("#2a1c16"), sc: rgb("#2a1c16"), th: 0.5pt)
  }

  // ══════════════ 躯干（灰白褶皱囊，上宽下窄并有分叶）══════════════
  {
    let tr = rgb("#c8c0b4"); let trL = rgb("#e0dad0"); let trD = rgb("#8a8276")
    let trunkp = ((352, 600), (392, 580), (440, 588), (470, 616), (500, 596), (536, 586), (570, 600), (598, 634), (612, 690), (622, 750), (640, 808), (654, 864), (660, 924), (654, 982), (636, 1034), (610, 1072), (588, 1092), (568, 1122), (552, 1160), (522, 1172), (492, 1152), (470, 1124), (436, 1112), (408, 1118), (378, 1102), (354, 1068), (342, 1024), (332, 970), (322, 910), (316, 850), (320, 794), (332, 740), (340, 690), (340, 640))
    blob(trunkp, tr, trD, 2.4pt, n: 12)
    // 左侧亮面
    blob(((356, 640), (388, 612), (430, 616), (446, 660), (442, 730), (438, 800), (424, 870), (408, 940), (396, 1000), (384, 1040), (360, 1020), (348, 960), (344, 880), (348, 800), (352, 720)), rgb("#e6e0d6"), rgb("#e6e0d600"), 0.2pt, n: 10)
    // 右侧暗面
    blob(((560, 640), (592, 660), (606, 720), (614, 790), (636, 850), (648, 920), (646, 980), (628, 1030), (604, 1066), (586, 1020), (590, 950), (580, 880), (566, 810), (556, 740), (552, 680)), rgb("#b0a89c"), rgb("#b0a89c00"), 0.2pt, n: 10)
    // 横向皱褶（多条弧线）
    for (yy, w, bend) in ((660, 110, 14), (688, 128, 16), (716, 134, 18), (746, 136, 18), (778, 140, 20), (812, 144, 22), (846, 146, 22), (880, 150, 24), (914, 154, 24), (948, 150, 24), (982, 140, 22), (1014, 130, 20), (1044, 118, 18), (1072, 100, 14)) {
      curve(((498 - w, yy), (498, yy + bend), (498 + w, yy - 2)), th: 2.0pt, col: "#8a8276", n: 10)
      curve(((498 - w + 10, yy + 6), (498, yy + bend + 7), (498 + w - 10, yy + 4)), th: 1.2pt, col: "#aaa296", n: 10)
    }
    // 纵向浅沟
    curve(((420, 640), (408, 720), (402, 810), (400, 900), (392, 990), (372, 1060)), th: 1.6pt, col: "#9a9286", n: 8)
    curve(((560, 640), (570, 730), (582, 820), (592, 910), (596, 990), (584, 1060)), th: 1.6pt, col: "#8a8276", n: 8)
    // 底部裂叶分叉
    curve(((470, 1120), (476, 1150), (492, 1172)), th: 2.0pt, col: "#6a6258")
    curve(((500, 1128), (508, 1154), (522, 1172)), th: 2.0pt, col: "#6a6258")
    curve(((540, 1110), (548, 1140), (552, 1160)), th: 2.0pt, col: "#6a6258")
  }

  // ══════════════ 根状突（Rootlets）：左右侧及底部珊瑚状分枝 ══════════════
  {
    let rootc = rgb("#b8b2a4"); let rootD = rgb("#3a342c"); let rootL = rgb("#d4cec0")
    // 递归分枝：depth 0 为主枝
    let rootlet(x, y, ang, len, depth, w) = {
      let a = ang * 1deg
      let ex = x + len * calc.cos(a); let ey = y + len * calc.sin(a)
      let mx = x + len * 0.5 * calc.cos(a + 0.25rad); let my = y + len * 0.5 * calc.sin(a + 0.25rad)
      curve(((x, y), (mx, my), (ex, ey)), th: (w + 3) * 1pt, col: rootD, n: 6)
      curve(((x, y), (mx, my), (ex, ey)), th: w * 1pt, col: rootc, n: 6)
      curve(((x, y), (mx, my), (ex, ey)), th: w * 0.4pt, col: rootL, n: 6)
      if depth > 0 {
        rootlet(ex, ey, ang - 36, len * 0.66, depth - 1, w * 0.70)
        rootlet(ex, ey, ang + 30, len * 0.60, depth - 1, w * 0.66)
        rootlet(mx, my, ang + (if ang > 180 { -64 } else { 64 }), len * 0.48, depth - 1, w * 0.52)
      }
    }
    let cluster(x, y, ang, len, n: 3, depth: 2, w: 8) = {
      for j in range(0, n) {
        let off = (j - (n - 1) / 2) * 34
        rootlet(x, y, ang + off, len * (0.86 + 0.12 * calc.rem(j, 2)), depth, w)
      }
    }
    // 左侧根群
    cluster(340, 652, 184, 62, n: 2, depth: 2, w: 7.5)
    cluster(330, 738, 166, 72, n: 2, depth: 2, w: 8.5)
    cluster(324, 846, 176, 60, n: 2, depth: 2, w: 8)
    cluster(328, 936, 200, 54, n: 2, depth: 2, w: 7.5)
    cluster(356, 1024, 218, 50, n: 2, depth: 2, w: 7.5)
    cluster(392, 1096, 250, 46, n: 2, depth: 2, w: 7)
    // 底部根群
    cluster(468, 1132, 268, 44, n: 2, depth: 2, w: 7)
    cluster(548, 1140, 296, 42, n: 2, depth: 2, w: 7)
    cluster(600, 1080, 320, 44, n: 2, depth: 2, w: 7)
    // 右侧根群
    cluster(614, 654, -6, 62, n: 2, depth: 2, w: 8.5)
    cluster(628, 756, 2, 74, n: 2, depth: 2, w: 9)
    cluster(652, 858, 10, 68, n: 2, depth: 2, w: 8.5)
    cluster(656, 954, 18, 62, n: 2, depth: 2, w: 8)
    cluster(630, 1036, 32, 54, n: 2, depth: 2, w: 7.5)
    // 躯干表面的小根突（微型分枝，散布）
    for (sx, sy) in ((388, 668), (516, 676), (560, 712), (402, 764), (490, 766), (552, 784), (428, 846), (504, 852), (558, 868), (398, 914), (468, 920), (530, 930), (420, 986), (494, 996), (556, 994), (452, 1046), (514, 1062)) {
      rootlet(sx, sy, 20 + calc.rem(sx, 100) * 2 - 20, 16, 1, 4.2)
    }
  }

  // ══════════════ 标注与引线 ══════════════
  {
    let lead(x1, y1, x2, y2) = {
      draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 2.4pt))
      draw.circle(P(x2, y2), radius: 6 * u, fill: black, stroke: none)
    }
    T(240, 105, [外套膜], size: 20pt)
    lead(292, 96, 430, 66)
    T(876, 246, [蔓足], size: 20pt)
    lead(768, 254, 536, 312)
    T(970, 460, [口], size: 20pt)
    lead(898, 468, 548, 508)
    T(118, 758, [根状突], size: 20pt)
    lead(178, 760, 284, 792)
    T(1082, 1018, [柄部], size: 20pt, anchor: "east")
    lead(900, 1024, 488, 896)
  }
})
