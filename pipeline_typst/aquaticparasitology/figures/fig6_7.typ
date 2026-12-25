// ── 图 6.7 鱼虱（Argulus）生活史：卵块—后无节幼体—幼体—成体（雌雄）─────────
// 原图 1250×1090：1 产于叶片上的卵块（Day 1 / Day 4 / Unhatched）；2 孵化出的
// 后无节幼体；3 幼体；4 雄成体；5 雌成体（红圈放大，附于太阳鱼体表）；中央为
// 宿主太阳鱼及其体表寄生的成体。坐标沿用原图像素。
#set page(width: 15.1cm, height: 13.244cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1090
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.644cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 10) = {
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
  let curve(pts, th: 1.0pt, col: black, dash: none, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th, dash: dash))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a3222") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a3222", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let feather(x1, y1, x2, y2, th: 1.0pt, col: "#2a2a20", barbs: 8, len: 6) = {
    line(x1, y1, x2, y2, th: th, col: col)
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    if L > 0.1 {
      let nx = -dy / L; let ny = dx / L
      for k in range(1, barbs + 1) {
        let t = k / (barbs + 1)
        let px = x1 + dx * t; let py = y1 + dy * t
        line(px, py, px + nx * len + dx / L * len * 0.4, py + ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
        line(px, py, px - nx * len + dx / L * len * 0.4, py - ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
      }
    }
  }
  let arrow(pts, col, th: 6pt, scale: 1.5) = draw.line(
    ..cr(pts, closed: false, n: 12), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale),
  )
  let teal = rgb("#6cc8c0"); let redc = rgb("#e8605a")

  // ══════════════ 1 卵块与叶片（左上）══════════════
  {
    T(45, 26, [1], size: 20pt, weight: "bold")
    // 细枝
    curve(((38, 64), (120, 36), (210, 22), (300, 22), (350, 40)), th: 2.6pt, col: "#6a4a2a")
    curve(((160, 26), (180, 46), (205, 66)), th: 1.8pt, col: "#6a4a2a")
    curve(((120, 40), (95, 56), (75, 74)), th: 1.8pt, col: "#6a4a2a")
    // 叶片（褐色彩叶，手绘叶形 + 网状脉）
    let leaf(cx, cy, rx, ry, ang, fill: rgb("#c8803c")) = {
      // 椭圆叶（略尖）
      let pts = ()
      for k in range(0, 40) {
        let a = k / 40 * 6.2832
        let px = rx * calc.cos(a); let py = ry * calc.sin(a) * (1 - 0.25 * calc.cos(a) * calc.cos(a) * 0)
        let x = cx + px * calc.cos(ang * 1deg) - py * calc.sin(ang * 1deg)
        let y = cy + px * calc.sin(ang * 1deg) + py * calc.cos(ang * 1deg)
        pts.push((x, y))
      }
      blob(pts, fill, rgb("#6a3e1e"), 1.3pt, n: 4)
      // 主脉 + 侧脉 + 细网
      let a = ang * 1deg
      let d1 = (cx - rx * calc.cos(a), cy - rx * calc.sin(a)); let d2 = (cx + rx * calc.cos(a), cy + rx * calc.sin(a))
      line(d1.at(0), d1.at(1), d2.at(0), d2.at(1), th: 1.4pt, col: "#6a3e1e")
      for j in range(-4, 5) {
        let t = 0.5 + j * 0.1
        let bx = cx - rx * calc.cos(a) + 2 * rx * calc.cos(a) * t; let by = cy - rx * calc.sin(a) + 2 * rx * calc.sin(a) * t
        let sgn = if j > 0 { 1 } else { -1 }
        line(bx, by, bx - sgn * ry * 0.4 * calc.sin(a), by + sgn * ry * 0.55 * calc.cos(a), th: 0.7pt, col: "#8a5a2a")
      }
      for j in range(0, 12) { line(cx - rx * 0.7 + j * rx * 0.12, cy - ry * 0.6, cx - rx * 0.6 + j * rx * 0.12, cy + ry * 0.7, th: 0.4pt, col: "#e0b070") }
    }
    leaf(158, 44, 62, 31, -12)
    leaf(262, 54, 56, 25, 6)
    leaf(366, 82, 42, 20, 18)
    // 卵块：一排鼓形卵囊（自左向右弯曲排列），浅色为 Day 1/Day 4，末端深色 Unhatched
    let eggrow = ()
    for j in range(0, 15) {
      let t = j / 14
      eggrow.push((52 + t * 365, 175 + 30 * calc.sin(t * 2.6) - 18 * t * t))
    }
    for j in range(0, 15) {
      let p = eggrow.at(j)
      let ang = -10 + j * 2.8
      // 卵囊（鼓形：圆角矩形）
      draw.rect(P(p.at(0) - 15, p.at(1) - 20), P(p.at(0) + 15, p.at(1) + 20), fill: rgb("#e8d8b0"), stroke: (paint: rgb("#6a5030"), thickness: 1.2pt), radius: 0.12cm)
      draw.rect(P(p.at(0) - 11, p.at(1) - 16), P(p.at(0) + 11, p.at(1) + 16), fill: rgb("#f4ecd0"), stroke: none, radius: 0.08cm)
      // 内部胚胎（Day 1 为浅色点，Day 4 为褐色团，Unhatched 为深黑）
      if j < 4 {
        for k in range(0, 4) { draw.circle(P(p.at(0) - 6 + k * 4, p.at(1) - 6 + calc.rem(k, 2) * 10), radius: 2.0 * u, fill: rgb("#b8a888"), stroke: none) }
      } else if j < 12 {
        draw.circle(P(p.at(0), p.at(1)), radius: 10 * u, fill: rgb("#8a6a4a"), stroke: none)
        draw.circle(P(p.at(0) - 2, p.at(1) - 2), radius: 4 * u, fill: rgb("#c8a878"), stroke: none)
        for k in range(0, 4) { draw.circle(P(p.at(0) - 8 + calc.rem(k, 2) * 16, p.at(1) - 8 + calc.floor(k / 2) * 16), radius: 2.2 * u, fill: rgb("#5a4030"), stroke: none) }
      } else {
        draw.circle(P(p.at(0), p.at(1)), radius: 10 * u, fill: rgb("#2a2018"), stroke: none)
      }
    }
    // 卵囊外的黏液带轮廓
    curve(((38, 162), (150, 196), (280, 196), (420, 182), (425, 214), (280, 228), (150, 226), (40, 192)), th: 2.0pt, col: "#c8b888")
    // 文字标签（三个色块）
    draw.rect(P(18, 116), P(96, 150), fill: rgb("#d8bc8c"), stroke: none)
    T(57, 133, [第 1 天], size: 11pt, weight: "bold")
    draw.rect(P(178, 116), P(256, 150), fill: rgb("#b89060"), stroke: none)
    T(217, 133, [第 4 天], size: 11pt, weight: "bold")
    draw.rect(P(304, 116), P(450, 150), fill: rgb("#3e2c20"), stroke: none)
    T(377, 133, [未孵化], size: 11pt, fill: white, weight: "bold")
  }

  // ══════════════ 宿主太阳鱼（中央）══════════════
  {
    let finC = rgb("#9c9455"); let finD = rgb("#3a381c"); let finL = rgb("#c0b470")
    // 尾鳍（右侧扇形，先画）
    let tail = ((935, 395), (1000, 350), (1060, 310), (1110, 292), (1132, 315), (1128, 380), (1150, 440), (1148, 495), (1108, 552), (1050, 560), (990, 545), (940, 520))
    blob(tail, finC, finD, 1.4pt)
    for j in range(0, 14) {
      let yy = 320 + j * 18
      curve(((940, 455 + (j - 7) * 4), (1050, yy + 10), (1138, yy)), th: 0.9pt, col: "#55522c")
    }
    // 背鳍（多棘，顶部尖刺）
    let dp = ()
    for j in range(0, 18) {
      let bx = 432 + j * 29
      let by = 340 - j * 3.2
      dp.push((bx, by))
    }
    for j in range(0, 18) {
      let bx = 432 + j * 29
      let by = 340 - j * 3.2
      dp.push((bx + 8, by - 62 - 14 * calc.sin(j / 17 * 3.14)))
      dp.push((bx + 18, by - 50 - 14 * calc.sin(j / 17 * 3.14)))
    }
    dp.push((940, 300)); dp.push((900, 330)); dp.push((800, 318)); dp.push((680, 322)); dp.push((560, 338))
    draw.line(..dp.map(p => P(p.at(0), p.at(1))), close: true, fill: finC, stroke: (paint: finD, thickness: 1.3pt))
    // 背鳍鳍棘与鳍条
    for j in range(0, 18) {
      let bx = 440 + j * 29
      let by = 336 - j * 3.2
      line(bx, by, bx + 10, by - 58 - 14 * calc.sin(j / 17 * 3.14), th: 1.4pt, col: "#4a4826")
      line(bx + 16, by - 6, bx + 27, by - 42 - 10 * calc.sin(j / 17 * 3.14), th: 0.8pt, col: "#4a4826")
    }
    // 臀鳍（右下方）
    let anal = ((760, 628), (800, 650), (850, 672), (900, 678), (945, 660), (960, 620), (920, 570), (850, 590), (790, 612))
    blob(anal, finC, finD, 1.3pt)
    for j in range(0, 9) { line(790 + j * 18, 625 - j * 4, 800 + j * 18, 665 - j * 3, th: 0.9pt, col: "#4a4826") }
    // 臀鳍与尾柄之间的小棘
    for j in range(0, 5) { line(925 + j * 8, 565, 922 + j * 8, 585, th: 1.2pt, col: "#4a4826") }
    // 腹鳍（左下方）
    let pelv = ((425, 600), (450, 655), (472, 690), (500, 678), (530, 690), (555, 660), (580, 640), (540, 600))
    blob(pelv, finC, finD, 1.2pt)
    for j in range(0, 7) { line(460 + j * 12, 605, 480 + j * 12, 680 - j * 3, th: 0.9pt, col: "#4a4826") }
    // 躯干轮廓
    let body = ((248, 548), (262, 512), (300, 478), (345, 440), (400, 400), (460, 365), (540, 335), (620, 315), (720, 300), (800, 298), (860, 310), (905, 335), (930, 380), (940, 430), (940, 490), (915, 530), (870, 560), (810, 590), (740, 620), (660, 640), (580, 650), (500, 640), (430, 618), (370, 595), (315, 575), (270, 562))
    blob(body, rgb("#7e884a"), rgb("#33361c"), 1.6pt)
    // 背部深橄榄色
    blob(((300, 478), (400, 400), (540, 335), (720, 300), (860, 310), (930, 380), (935, 440), (860, 430), (760, 430), (660, 440), (560, 455), (460, 480), (380, 512), (320, 545)), rgb("#4c5830"), rgb("#4c583000"), 0.2pt)
    // 体侧黄绿亮带
    blob(((330, 560), (430, 500), (560, 460), (700, 450), (840, 470), (920, 490), (900, 540), (800, 570), (680, 590), (560, 600), (440, 600)), rgb("#b0b468"), rgb("#b0b46800"), 0.2pt)
    // 腹部浅黄褐
    blob(((390, 600), (500, 620), (620, 625), (740, 600), (830, 570), (870, 545), (820, 585), (720, 618), (600, 638), (490, 632), (420, 615)), rgb("#cfb684"), rgb("#cfb68400"), 0.2pt)
    // 头部蓝灰（颊部/鳃盖）
    blob(((270, 520), (310, 470), (380, 435), (450, 440), (470, 500), (450, 560), (390, 590), (320, 575)), rgb("#a8bab0"), rgb("#a8bab000"), 0.2pt)
    blob(((360, 500), (410, 470), (450, 490), (450, 540), (410, 570), (360, 560)), rgb("#c0ccc0"), rgb("#c0ccc000"), 0.2pt)
    // 眼（大、黑色瞳孔 + 淡黄虹膜）
    draw.circle(P(356, 470), radius: 34 * u, fill: rgb("#f0ecd8"), stroke: (paint: rgb("#3a3a1c"), thickness: 1.6pt))
    draw.circle(P(358, 470), radius: 21 * u, fill: rgb("#141410"), stroke: none)
    draw.circle(P(350, 462), radius: 6 * u, fill: rgb("#f8f4e8"), stroke: none)
    // 口（微张，下颌）
    curve(((246, 548), (270, 540), (295, 545), (312, 558)), th: 2.2pt, col: "#33361c")
    curve(((252, 556), (278, 562), (304, 566), (320, 560)), th: 1.4pt, col: "#8a6a48")
    // 鳃盖弧线
    curve(((450, 430), (468, 480), (466, 545), (430, 585)), th: 2.0pt, col: "#3a3c20")
    curve(((435, 438), (452, 485), (450, 542), (414, 578)), th: 1.1pt, col: "#6a6a3c")
    // 胸鳍（扇状，位于鳃盖后下方）
    let pect = ((480, 585), (530, 580), (590, 610), (620, 665), (600, 690), (550, 668), (500, 630))
    blob(pect, rgb("#c8b480d0"), rgb("#4a4428"), 1.2pt)
    for j in range(0, 8) { line(486, 590 + j * 3, 605 - j * 5, 630 + j * 8, th: 0.9pt, col: "#5a5028") }
    // 体表斑纹：暗色斑块 + 浅色小点 + 鳞片弧线
    for (p, rx, ry) in (((390, 380), 16, 11), ((470, 345), 18, 12), ((560, 320), 15, 10), ((650, 305), 18, 11), ((740, 300), 16, 10)) {
      draw.circle(P(p.at(0), p.at(1)), radius: (rx * u, ry * u), fill: rgb("#4e5a30"), stroke: none)
    }
    for j in range(0, 5) {
      for k in range(0, 9) {
        let px = 480 + k * 44 + calc.rem(j, 2) * 16; let py = 450 + j * 32
        curve(((px, py), (px + 8, py - 8), (px + 18, py - 10)), th: 1.3pt, col: "#5e6838")
      }
    }
    for j in range(0, 20) {
      let px = 430 + calc.rem(j * 53, 430); let py = 380 + calc.rem(j * 37, 180)
      draw.circle(P(px, py), radius: 3.2 * u, fill: rgb("#d8d080"), stroke: none)
    }
    // 侧线（弧线）
    curve(((430, 520), (520, 480), (640, 450), (760, 440), (880, 445)), th: 1.4pt, col: "#4a4a26")
    // 鱼体上的成体鱼虱：青绿小圈内的两只（交配/附着）
    draw.circle(P(595, 425), radius: 36 * u, fill: rgb("#e8705020"), stroke: (paint: teal, thickness: 3.0pt))
    for (cx, cy, rr, ang) in ((583, 432, 13, 20), (606, 420, 12, -25)) {
      oval(cx, cy, rr + 3, rr - 1, fill: rgb("#d89060"), sc: "#5a3a20", th: 1.0pt)
      draw.circle(P(cx - 4, cy - 2), radius: 2.4 * u, fill: rgb("#3a2414"), stroke: none)
      draw.circle(P(cx + 4, cy - 2), radius: 2.4 * u, fill: rgb("#3a2414"), stroke: none)
      for j in range(0, 3) {
        let sx = cx - 10 + j * 8
        curve(((sx, cy + 8), (sx - 5, cy + 18), (sx - 8, cy + 26)), th: 1.2pt, col: "#5a3a20")
      }
    }
    // 其他散在的小鱼虱（半透明淡色）
    for (cx, cy) in ((832, 462), (730, 640)) {
      oval(cx, cy, 12, 10, fill: rgb("#d8c8a8c0"), sc: "#6a5a44", th: 0.9pt)
      draw.circle(P(cx - 3, cy - 2), radius: 2 * u, fill: rgb("#4a3a28"), stroke: none)
      draw.circle(P(cx + 3, cy - 2), radius: 2 * u, fill: rgb("#4a3a28"), stroke: none)
      for j in range(0, 3) { curve(((cx - 8 + j * 8, cy + 6), (cx - 10 + j * 8, cy + 16)), th: 1.0pt, col: "#6a5a44") }
    }
    // 从鱼体青绿小圈引向放大圆圈的青绿引线
    draw.line(P(585, 462), P(430, 648), stroke: (paint: teal, thickness: 3.0pt))
  }

  // ══════════════ 2 后无节幼体（右上）══════════════
  {
    T(945, 36, [2], size: 20pt, weight: "bold")
    let cx = 1040; let cy = 110
    // 身体（近圆形，半透明灰蓝）
    blob(((cx, 32), (cx + 34, 38), (cx + 56, 70), (cx + 58, 112), (cx + 42, 150), (cx + 20, 168), (cx, 172), (cx - 20, 168), (cx - 42, 150), (cx - 58, 112), (cx - 56, 70), (cx - 34, 38)), rgb("#cfd4d0"), rgb("#3a3c3a"), 1.3pt)
    // 内部粉红色消化道（纵行 + 两侧盲囊）
    blob(((cx - 8, 92), (cx, 84), (cx + 8, 92), (cx + 10, 130), (cx, 148), (cx - 10, 130)), rgb("#d87868"), rgb("#7a3a30"), 0.9pt)
    curve(((cx - 8, 104), (cx - 26, 96), (cx - 30, 80)), th: 3.2pt, col: "#d87868")
    curve(((cx + 8, 104), (cx + 26, 96), (cx + 30, 80)), th: 3.2pt, col: "#d87868")
    curve(((cx - 6, 124), (cx - 22, 132), (cx - 26, 146)), th: 2.6pt, col: "#d87868")
    curve(((cx + 6, 124), (cx + 22, 132), (cx + 26, 146)), th: 2.6pt, col: "#d87868")
    // 眼：一对大黑色复眼斑 + 小黑色眼点
    for sgn in (-1, 1) {
      draw.circle(P(cx + sgn * 24, 56), radius: 15 * u, fill: rgb("#2a2a28"), stroke: none)
      for j in range(0, 5) { draw.circle(P(cx + sgn * 24 - 8 + calc.rem(j, 3) * 8, 50 + calc.floor(j / 3) * 10), radius: 2.6 * u, fill: rgb("#8a8a86"), stroke: none) }
      draw.circle(P(cx + sgn * 12, 48), radius: 5 * u, fill: rgb("#141412"), stroke: none)
    }
    // 第一触角（长、多分枝，向左右上方展开）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 44, 62), (cx + sgn * 84, 40), (cx + sgn * 112, 20), (cx + sgn * 132, 8)), th: 2.4pt, col: "#3a3c3a")
      curve(((cx + sgn * 60, 66), (cx + sgn * 96, 52), (cx + sgn * 124, 38), (cx + sgn * 138, 30)), th: 2.2pt, col: "#3a3c3a")
      for j in range(0, 5) {
        let t = 0.25 + j * 0.15
        feather(cx + sgn * (44 + 60 * t), 62 - 30 * t, cx + sgn * (56 + 60 * t), 44 - 30 * t, th: 0.9pt, col: "#3a3c3a", barbs: 4, len: 4)
        line(cx + sgn * (56 + 60 * t), 64 - 14 * t, cx + sgn * (68 + 60 * t), 74 - 14 * t, th: 1.0pt, col: "#3a3c3a")
      }
    }
    // 3 对游泳足（腹面，羽状）
    for j in range(0, 3) {
      let yy = 118 + j * 18
      for sgn in (-1, 1) {
        curve(((cx + sgn * 32, yy), (cx + sgn * 54, yy + 6), (cx + sgn * 66, yy + 22)), th: 1.5pt, col: "#3a3c3a")
        feather(cx + sgn * 64, yy + 20, cx + sgn * 74, yy + 42, th: 0.8pt, col: "#3a3c3a", barbs: 5, len: 4)
      }
    }
    // 腹部分节（窄，向下延伸）与尾叉
    for j in range(0, 3) {
      let yy = 168 + j * 15
      let hw = 15 - j * 3
      blob(((cx - hw, yy), (cx, yy + 3), (cx + hw, yy), (cx + hw - 1, yy + 13), (cx, yy + 16), (cx - hw + 1, yy + 13)), rgb("#c8ccc8"), rgb("#3a3c3a"), 0.9pt, n: 6)
      line(cx - hw, yy + 7, cx - hw - 14, yy + 12, th: 1.0pt, col: "#3a3c3a")
      line(cx + hw, yy + 7, cx + hw + 14, yy + 12, th: 1.0pt, col: "#3a3c3a")
    }
    for sgn in (-1, 1) { feather(cx + sgn * 8, 212, cx + sgn * 18, 230, th: 1.0pt, col: "#3a3c3a", barbs: 4, len: 4) }
  }

  // ══════════════ 3 幼体（右下）══════════════
  {
    T(922, 826, [3], size: 20pt, weight: "bold")
    let cx = 1015; let cy = 870
    // 身体（卵圆形，灰粉，中央粉红）
    blob(((cx, 774), (cx + 34, 782), (cx + 62, 810), (cx + 72, 850), (cx + 66, 895), (cx + 42, 925), (cx + 18, 940), (cx, 944), (cx - 18, 940), (cx - 42, 925), (cx - 66, 895), (cx - 72, 850), (cx - 62, 810), (cx - 34, 782)), rgb("#d4ccc4"), rgb("#3a3630"), 1.4pt)
    // 中央粉红内脏区与口器
    blob(((cx - 26, 806), (cx, 796), (cx + 26, 806), (cx + 30, 850), (cx + 18, 888), (cx, 896), (cx - 18, 888), (cx - 30, 850)), rgb("#e0b0a8"), rgb("#8a5a50"), 0.9pt)
    curve(((cx, 800), (cx, 850), (cx, 886)), th: 2.4pt, col: "#b06050")
    curve(((cx - 8, 846), (cx - 22, 840), (cx - 26, 826)), th: 2.6pt, col: "#c87868")
    curve(((cx + 8, 846), (cx + 22, 840), (cx + 26, 826)), th: 2.6pt, col: "#c87868")
    // 眼（一对黑色大眼）
    for sgn in (-1, 1) {
      draw.circle(P(cx + sgn * 30, 820), radius: 11 * u, fill: rgb("#1e1e1c"), stroke: none)
      draw.circle(P(cx + sgn * 30, 820), radius: 4 * u, fill: rgb("#5a5a56"), stroke: none)
    }
    // 前侧触角（短，向外弯）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 56, 806), (cx + sgn * 76, 780), (cx + sgn * 96, 772)), th: 2.2pt, col: "#3a3630")
      line(cx + sgn * 86, 776, cx + sgn * 104, 762, th: 1.4pt, col: "#3a3630")
      line(cx + sgn * 90, 778, cx + sgn * 106, 786, th: 1.4pt, col: "#3a3630")
    }
    // 4 对胸足（自腹侧伸出，末端长羽状刚毛，呈扇形排开）
    for j in range(0, 4) {
      let yy = 886 + j * 22
      for sgn in (-1, 1) {
        let bx = cx + sgn * (26 - j * 2); let by = yy
        curve(((bx, by), (bx + sgn * 34, by + 8), (bx + sgn * 54, by + 26)), th: 3.0pt, col: "#3a3630")
        curve(((bx, by), (bx + sgn * 34, by + 8), (bx + sgn * 54, by + 26)), th: 1.6pt, col: "#c8c0b0")
        // 两束羽状刚毛
        feather(bx + sgn * 52, by + 24, bx + sgn * 70, by + 56 + j * 6, th: 1.0pt, col: "#3a3630", barbs: 7, len: 5)
        feather(bx + sgn * 40, by + 14, bx + sgn * 44, by + 52 + j * 4, th: 0.9pt, col: "#3a3630", barbs: 6, len: 4)
      }
    }
    // 腹部末端（小、分节）与尾叉
    blob(((cx - 18, 950), (cx + 18, 950), (cx + 15, 982), (cx, 990), (cx - 15, 982)), rgb("#c8c0b8"), rgb("#3a3630"), 1.0pt, n: 6)
    for sgn in (-1, 1) {
      curve(((cx + sgn * 10, 986), (cx + sgn * 22, 1012), (cx + sgn * 28, 1040)), th: 1.5pt, col: "#3a3630")
      feather(cx + sgn * 27, 1036, cx + sgn * 34, 1058, th: 0.9pt, col: "#3a3630", barbs: 4, len: 4)
    }
  }

  // ══════════════ 大青绿圈：4 雄成体 + 5 雌成体 ══════════════
  {
    draw.circle(P(282, 848), radius: 246 * u, fill: rgb("#eef8f6"), stroke: (paint: teal, thickness: 3.6pt))
    // —— 5 雌成体（左上，体大，腹面透视图）——
    T(72, 756, [5], size: 20pt, weight: "bold")
    let cx = 238; let cy = 776
    // 背甲（宽卵形，黄褐/灰绿，半透明）
    blob(((cx - 150, 790), (cx - 146, 752), (cx - 120, 714), (cx - 70, 688), (cx - 10, 672), (cx + 60, 672), (cx + 120, 692), (cx + 152, 730), (cx + 158, 780), (cx + 142, 826), (cx + 100, 862), (cx + 40, 882), (cx - 30, 888), (cx - 90, 884), (cx - 130, 860), (cx - 148, 826)), rgb("#d8c088"), rgb("#4a3c22"), 1.5pt)
    // 背甲外周暗带（半透明边缘）
    draw.circle(P(cx, cy + 8), radius: (136 * u, 92 * u), fill: rgb("#c0905020"), stroke: none)
    // 内部器官底色（粉/橙红）
    blob(((cx - 80, 770), (cx - 40, 735), (cx + 40, 725), (cx + 110, 745), (cx + 130, 790), (cx + 96, 830), (cx + 30, 846), (cx - 40, 846), (cx - 90, 820)), rgb("#e8b090"), rgb("#8a4a34"), 1.0pt)
    // 红色分支消化道（中央向四周分叉）
    curve(((cx + 70, 756), (cx + 20, 770), (cx - 40, 790), (cx - 90, 806)), th: 7pt, col: "#c0503a", n: 10)
    curve(((cx + 20, 770), (cx - 10, 742), (cx - 40, 722)), th: 3.4pt, col: "#c0503a")
    curve(((cx - 20, 782), (cx - 20, 820), (cx - 24, 846)), th: 3.4pt, col: "#c0503a")
    curve(((cx + 24, 770), (cx + 50, 794), (cx + 66, 822)), th: 3.2pt, col: "#c0503a")
    curve(((cx - 60, 796), (cx - 86, 776), (cx - 108, 756)), th: 3.0pt, col: "#c0503a")
    // 吸盘（右上方，环状，带放射纹）
    for rr in (34, 25, 16) {
      draw.circle(P(cx + 42, 720), radius: rr * u, fill: if rr == 34 { rgb("#c8a070") } else { none }, stroke: (paint: rgb("#5a3a24"), thickness: 1.3pt))
    }
    for j in range(0, 18) { let a = j / 18 * 6.2832; line(cx + 42 + 25 * calc.cos(a), 720 + 25 * calc.sin(a), cx + 42 + 34 * calc.cos(a), 720 + 34 * calc.sin(a), th: 0.8pt, col: "#7a5a3a") }
    draw.circle(P(cx + 42, 720), radius: 8 * u, fill: rgb("#8a6a48"), stroke: none)
    // 吻/口器（吸盘左侧，盘卷的小管）
    curve(((cx + 10, 716), (cx + 2, 732), (cx + 14, 742), (cx + 26, 734)), th: 3.4pt, col: "#7a4a30")
    // 第二吸盘（下方偏右）
    for rr in (26, 18) { draw.circle(P(cx + 80, 790), radius: rr * u, fill: if rr == 26 { rgb("#c8a070") } else { none }, stroke: (paint: rgb("#5a3a24"), thickness: 1.2pt)) }
    draw.circle(P(cx + 80, 790), radius: 8 * u, fill: rgb("#8a6a48"), stroke: none)
    // 卵粒（粉色小圆球，成排位于左下腹）
    for r in range(0, 5) {
      for c in range(0, 10) {
        let px = cx - 106 + c * 9 + r * 5; let py = 804 + r * 7 - c * 1.2
        if px < cx + 10 { draw.circle(P(px, py), radius: 4.0 * u, fill: rgb("#e8a090"), stroke: (paint: rgb("#8a4a3a"), thickness: 0.6pt)) }
      }
    }
    // 胸肢（4 对，位于左下方，分节并带弯爪）
    for j in range(0, 4) {
      let bx = cx - 96 + j * 5; let by = 772 + j * 19
      let pts = ((bx, by), (bx - 30, by + 8), (bx - 52, by + 26), (bx - 64, by + 48))
      for i in range(0, 3) {
        let a = pts.at(i); let b = pts.at(i + 1)
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 6.0pt, col: "#3a2a1a")
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 3.8pt, col: "#c8a870")
      }
      curve((pts.at(3), (bx - 74, by + 60), (bx - 66, by + 76)), th: 4.0pt, col: "#3a2a1a")
      curve((pts.at(3), (bx - 74, by + 60), (bx - 66, by + 76)), th: 2.2pt, col: "#b89860")
      for k in range(0, 6) { line(bx - 68 + k * 2, by + 56 + k * 2, bx - 78 + k * 2, by + 60 + k * 2, th: 0.9pt, col: "#3a2a1a") }
    }
    // 左侧羽状附肢（触角/游泳毛簇）
    for (ex, ey) in ((cx - 168, 724), (cx - 180, 766), (cx - 168, 806)) {
      feather(cx - 130, 776, ex, ey, th: 1.4pt, col: "#4a3a22", barbs: 7, len: 6)
    }
    // 腹部尾叶（左下方，两片叶状）
    blob(((cx - 150, 850), (cx - 172, 880), (cx - 170, 912), (cx - 150, 920), (cx - 128, 902), (cx - 124, 870)), rgb("#d8bc84"), rgb("#4a3c22"), 1.3pt)
    blob(((cx - 128, 858), (cx - 142, 888), (cx - 136, 914), (cx - 116, 916), (cx - 100, 896), (cx - 100, 868)), rgb("#d0b47c"), rgb("#4a3c22"), 1.3pt)
    T(392, 760, [♀], size: 22pt)

    // —— 4 雄成体（右下，体小，无卵）——
    T(170, 1028, [4], size: 20pt, weight: "bold")
    let mx = 372; let my = 970
    blob(((mx - 108, 978), (mx - 102, 950), (mx - 80, 922), (mx - 40, 906), (mx + 10, 900), (mx + 60, 910), (mx + 96, 936), (mx + 110, 970), (mx + 100, 1006), (mx + 68, 1032), (mx + 20, 1044), (mx - 30, 1040), (mx - 74, 1024), (mx - 100, 1002)), rgb("#d8c088"), rgb("#4a3c22"), 1.5pt)
    // 内部器官
    blob(((mx - 50, 964), (mx - 10, 944), (mx + 50, 944), (mx + 84, 966), (mx + 68, 1000), (mx + 20, 1014), (mx - 30, 1010), (mx - 58, 988)), rgb("#e8b8a0"), rgb("#8a4a34"), 0.9pt)
    curve(((mx + 40, 958), (mx + 0, 970), (mx - 50, 988)), th: 5pt, col: "#c0503a")
    curve(((mx, 966), (mx - 10, 946), (mx - 24, 936)), th: 2.6pt, col: "#c0503a")
    // 吸盘（右上方）
    for rr in (24, 16, 9) { draw.circle(P(mx + 46, 952), radius: rr * u, fill: if rr == 24 { rgb("#c8a070") } else { none }, stroke: (paint: rgb("#5a3a24"), thickness: 1.2pt)) }
    for j in range(0, 14) { let a = j / 14 * 6.2832; line(mx + 46 + 16 * calc.cos(a), 952 + 16 * calc.sin(a), mx + 46 + 24 * calc.cos(a), 952 + 24 * calc.sin(a), th: 0.7pt, col: "#7a5a3a") }
    // 口器卷曲
    curve(((mx + 18, 944), (mx + 10, 958), (mx + 22, 968), (mx + 34, 960)), th: 2.8pt, col: "#7a4a30")
    // 胸肢（3 对，左下，带弯爪）
    for j in range(0, 4) {
      let bx = mx - 72 + j * 5; let by = 964 + j * 15
      let pts = ((bx, by), (bx - 22, by + 10), (bx - 40, by + 24), (bx - 50, by + 42))
      for i in range(0, 3) {
        let a = pts.at(i); let b = pts.at(i + 1)
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 4.8pt, col: "#3a2a1a")
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 2.8pt, col: "#c8a870")
      }
      curve((pts.at(3), (bx - 58, by + 52), (bx - 52, by + 64)), th: 3.2pt, col: "#3a2a1a")
      for k in range(0, 5) { line(bx - 54 + k * 2, by + 48 + k * 2, bx - 62 + k * 2, by + 52 + k * 2, th: 0.8pt, col: "#3a2a1a") }
    }
    for (ex, ey) in ((mx - 136, 946), (mx - 146, 980), (mx - 136, 1012)) {
      feather(mx - 104, 970, ex, ey, th: 1.2pt, col: "#4a3a22", barbs: 6, len: 5)
    }
    // 腹部尾叶
    blob(((mx - 112, 1004), (mx - 130, 1026), (mx - 130, 1052), (mx - 112, 1058), (mx - 94, 1042), (mx - 92, 1018)), rgb("#d8bc84"), rgb("#4a3c22"), 1.2pt)
    blob(((mx - 94, 1010), (mx - 108, 1034), (mx - 104, 1054), (mx - 86, 1054), (mx - 72, 1038), (mx - 72, 1016)), rgb("#d0b47c"), rgb("#4a3c22"), 1.2pt)
    T(450, 946, [♂], size: 22pt)
  }

  // ══════════════ 流程箭头（按原图方向）══════════════
  // 1 → 2：红色右上粗箭头
  arrow(((520, 62), (580, 46), (660, 42), (750, 48)), redc, th: 9pt, scale: 1.8)
  // 2 → 3：右侧青绿下行粗箭头
  arrow(((1226, 420), (1240, 480), (1238, 570), (1218, 646)), teal, th: 9pt, scale: 1.8)
  // 3 → 4/5：右下向左上（上方那根）
  arrow(((726, 704), (670, 716), (600, 720), (506, 718)), teal, th: 9pt, scale: 1.8)
  // 3 → 4：下方向左
  arrow(((792, 978), (740, 988), (660, 990), (570, 986)), teal, th: 9pt, scale: 1.8)
  // 4/5 → 1：左侧向上
  arrow(((70, 622), (56, 560), (58, 480), (78, 380)), teal, th: 9pt, scale: 1.8)
})
