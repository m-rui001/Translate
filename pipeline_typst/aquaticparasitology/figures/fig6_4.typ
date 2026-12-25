// ── 图 6.4 寄生桡足类（具羽状吸着器/羽状触手）生活史与体内发育阶段 ──────────
// 原图 1250×1093：中央为成虫雌体（顶部羽状 plume、蓝色躯干与长尾，尾内剖视示
// 体内发育阶段）；左列 5→3 为体内幼体阶段，右列 6、7 为自由生活雌雄成体与
// 带卵囊雌体，1 为无节幼体，2 为卵。坐标沿用原图像素。
#set page(width: 15.1cm, height: 13.279cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1093
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.679cm), fill: white, stroke: none)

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
  // 羽毛状刚毛
  let feather(x1, y1, x2, y2, th: 0.9pt, col: "#2a2a20", barbs: 8, len: 6) = {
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
  // 绕点旋转
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let rpts(pts, cx, cy, deg) = pts.map(p => rot(p, cx, cy, deg))
  // 倾斜椭圆
  let tellipse(cx, cy, rx, ry, deg, fill, sc, th: 1.2pt) = {
    let pts = ()
    for k in range(0, 64) {
      let a = k / 64 * 6.2832
      pts.push(rot((cx + rx * calc.cos(a), cy + ry * calc.sin(a)), cx, cy, deg))
    }
    draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  }
  let arrow(pts, col, th: 4.5pt, scale: 1.0) = draw.line(
    ..cr(pts, closed: false, n: 12), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale),
  )
  let teal = rgb("#5cc4b4"); let redc = rgb("#e05a54")
  let blue = rgb("#3a4a9a"); let blueD = rgb("#1a2258"); let blueL = rgb("#8a9ad8")
  let eggs = rgb("#e2b43a"); let eggsD = rgb("#8a6a1a")

  // ══════════════ 中央成虫：顶部羽状附肢（plume）══════════════
  {
    // 羽状附肢基部的深蓝扇形托座
    blob(((520, 360), (545, 300), (585, 255), (640, 240), (695, 255), (735, 300), (760, 360), (700, 380), (640, 384), (580, 380)), rgb("#2a2a7a"), rgb("#101040"), 1.2pt)
    // 中央竖立小触手（顶端指状，有白色斑点）
    blob(((622, 120), (630, 82), (642, 78), (648, 120), (646, 340), (624, 340)), rgb("#3a3a9a"), rgb("#101040"), 1.2pt)
    // 顶端指状冠（7 个手指状突起）
    for j in range(0, 7) {
      let ang = -60 + j * 20
      let a = ang * 1deg
      let ex = 634 + 42 * calc.sin(a); let ey = 86 - 30 * calc.cos(a)
      line(634, 88, ex, ey, th: 5.5pt, col: "#1a1a5a")
      line(634, 88, ex, ey, th: 3.6pt, col: "#5a6ac8")
      draw.circle(P(ex, ey), radius: 3.0 * u, fill: rgb("#c8d0f8"), stroke: none)
    }
    // 羽状 plume：约 24 枝自基部呈扇形向上展开
    for j in range(0, 25) {
      let ang = -78 + j * (156 / 24)
      let a = ang * 1deg
      let L = 230 + 28 * calc.sin(j / 24 * 3.14) + 14 * calc.sin(j * 1.7)
      let bx = 640 + 60 * calc.sin(a) * 0.35
      let by = 365
      let mx = bx + (L * 0.55) * calc.sin(a)
      let my = by - (L * 0.55) * calc.cos(a) - 30
      let ex = bx + (L * 0.82) * calc.sin(a)
      let ey = by - (L * 0.95) * calc.cos(a) - 25
      // 羽轴（蓝紫色）
      curve(((bx, by), (mx, my), (ex, ey)), th: 3.2pt, col: "#1a1a58", n: 8)
      curve(((bx, by), (mx, my), (ex, ey)), th: 1.8pt, col: "#6a78c8", n: 8)
      // 两侧细羽枝（白色/浅蓝）
      let n = 16
      for k in range(1, n) {
        let t = k / n
        let px = bx + (ex - bx) * t + (mx - (bx + ex) / 2) * 0.5 * calc.sin(t * 3.14)
        let py = by + (ey - by) * t + (my - (by + ey) / 2) * 0.5 * calc.sin(t * 3.14)
        let sgn = if ang < 0 { -1 } else { 1 }
        line(px, py, px + sgn * 26 - 8 * calc.sin(a), py - 16 - 6 * calc.cos(a), th: 0.9pt, col: "#d8dcf0")
        line(px, py, px - sgn * 6 - 8 * calc.sin(a), py - 22 - 6 * calc.cos(a), th: 0.8pt, col: "#c0c8e8")
      }
      // 端部白色点
      draw.circle(P(ex, ey), radius: 3.0 * u, fill: rgb("#e8eaf8"), stroke: none)
    }
    // 基部的放射状白/蓝条纹（羽枝基部簇）
    for j in range(0, 18) {
      let ang = -80 + j * 9.4
      let a = ang * 1deg
      line(640 + 30 * calc.sin(a), 370, 640 + 115 * calc.sin(a), 365 - 115 * calc.cos(a) - 20, th: 1.6pt, col: "#c8d0f0")
    }
  }

  // ══════════════ 中央成虫：蓝紫色躯干（头节）+ 环纹颈部 + 长尾 ══════════
  {
    // 头节（蓝色光滑瓶状）
    blob(((592, 368), (640, 356), (688, 368), (700, 405), (694, 448), (672, 482), (640, 494), (608, 482), (586, 448), (580, 405)), rgb("#4a5ab8"), rgb("#101a58"), 1.3pt)
    // 头节左侧高光
    blob(((598, 380), (622, 372), (630, 410), (620, 462), (600, 450), (592, 415)), rgb("#7a88d8"), rgb("#7a88d800"), 0.2pt)
    // 颈部（淡蓝白，环纹 + 侧缘小刺）
    blob(((600, 492), (640, 486), (680, 492), (692, 530), (690, 600), (672, 622), (640, 628), (608, 622), (590, 600), (588, 530)), rgb("#c8d0e0"), rgb("#3a4a78"), 1.1pt)
    for j in range(0, 9) {
      let yy = 502 + j * 13
      curve(((594, yy), (640, yy + 5), (686, yy)), th: 0.9pt, col: "#4a5a88")
      // 侧缘短刺
      line(590, yy + 2, 576, yy + 6, th: 1.2pt, col: "#2a3a68")
      line(690, yy + 2, 704, yy + 6, th: 1.2pt, col: "#2a3a68")
    }
    // 中央深蓝纵沟
    curve(((640, 495), (640, 560), (640, 620)), th: 2.0pt, col: "#2a3a78")
    // 长尾（蓝色，向后渐细，密布环纹与侧缘小刚毛）
    let tail = ()
    for j in range(0, 26) {
      let t = j / 25
      let hw = 46 * (1 - t * 0.55) + 3 * calc.sin(t * 3.14)
      tail.push((640 - hw, 622 + t * 350))
    }
    for j in range(0, 26) {
      let t = 1 - j / 25
      let hw = 46 * (1 - t * 0.55) + 3 * calc.sin(t * 3.14)
      tail.push((640 + hw, 622 + t * 350))
    }
    blob(tail, rgb("#4878c0"), rgb("#102a58"), 1.3pt, n: 5)
    // 尾部渐深（下端深蓝）
    blob(((596, 830), (684, 830), (672, 950), (658, 972), (640, 976), (623, 972), (608, 950)), rgb("#2a5aa8"), rgb("#2a5aa800"), 0.2pt)
    // 环纹
    for j in range(0, 38) {
      let yy = 632 + j * 9
      let t = (yy - 622) / 350
      let hw = 44 * (1 - t * 0.55)
      curve(((640 - hw, yy), (640, yy + 3), (640 + hw, yy)), th: 0.8pt, col: "#1a3a78")
    }
    // 侧缘小刚毛（每节一对，向两侧斜伸）
    for j in range(0, 36) {
      let yy = 630 + j * 9.5
      let t = (yy - 622) / 350
      let hw = 47 * (1 - t * 0.55)
      line(640 - hw, yy, 640 - hw - 14 - 4 * calc.sin(j), yy + 3, th: 1.1pt, col: "#1a2a58")
      line(640 + hw, yy, 640 + hw + 14 + 4 * calc.sin(j), yy + 3, th: 1.1pt, col: "#1a2a58")
    }
    // 尾端尖
    blob(((626, 966), (640, 958), (654, 966), (644, 986), (640, 990), (636, 986)), rgb("#2a4a98"), rgb("#102040"), 1.0pt)

    // 尾内剖视（红色椭圆）：显示体内寄生的幼体阶段（5→4→3→1 微型图示）
    draw.circle(P(652, 712), radius: (46 * u, 128 * u), fill: rgb("#bfe0ea"), stroke: none)
    draw.circle(P(652, 712), radius: (46 * u, 128 * u), fill: none, stroke: (paint: redc, thickness: 1.8pt))
    // 微型幼体（自上而下：带卵黄的长形幼体、弯曲幼体、两个小幼体/卵）
    oval(650, 628, 12, 24, fill: rgb("#d8c8a0"), sc: "#4a3a22", th: 0.8pt)
    for j in range(0, 12) { draw.circle(P(646 + calc.rem(j, 3) * 4, 614 + calc.floor(j / 3) * 4), radius: 1.6 * u, fill: eggs, stroke: none) }
    curve(((640, 612), (626, 596), (636, 586)), th: 1.4pt, col: "#4a3a22")
    curve(((660, 612), (674, 596), (664, 586)), th: 1.4pt, col: "#4a3a22")
    curve(((650, 655), (636, 670), (642, 690), (660, 700)), th: 3.2pt, col: "#c8b898")
    curve(((650, 655), (636, 670), (642, 690), (660, 700)), th: 0.8pt, col: "#4a3a22")
    oval(654, 728, 9, 22, fill: rgb("#d8c8a0"), sc: "#4a3a22", th: 0.8pt)
    for j in range(0, 3) { draw.circle(P(654, 720 + j * 8), radius: 2.6 * u, fill: eggs, stroke: none) }
    oval(648, 790, 10, 20, fill: rgb("#c8d8e8"), sc: "#3a4a5a", th: 0.8pt)
    for (dx, dy) in ((-3, -6), (3, 2), (-2, 8)) { draw.circle(P(648 + dx, 790 + dy), radius: 2.2 * u, fill: rgb("#8a9aa8"), stroke: none) }
    for j in range(0, 4) {
      line(640, 806 + j * 2, 626 + j * 2, 826, th: 0.7pt, col: "#3a4a5a")
      line(652, 806 + j * 2, 666 - j * 2, 826, th: 0.7pt, col: "#3a4a5a")
    }
    // 尾基红色小圆圈（与 2 卵相连）
    draw.circle(P(622, 974), radius: 26 * u, fill: none, stroke: (paint: redc, thickness: 2.0pt))
    draw.line(P(604, 974), P(550, 988), stroke: (paint: redc, thickness: 1.5pt))
  }

  // ══════════════ 5 Juv. ♀（左上红椭圆内的大型幼体）══════════════
  {
    let cx = 280; let cy = 136; let ang = -24
    tellipse(cx, cy, 268, 128, ang, rgb("#f6f4f0"), redc, th: 2.4pt)
    T(178, 64, [5], size: 18pt, weight: "bold")
    // 虫体（长梭形，尾端尖细在左下，头端宽在右上）
    let b = rpts(((60, 272), (95, 240), (160, 205), (250, 160), (320, 118), (360, 100), (392, 104), (398, 126), (386, 148), (350, 166), (270, 198), (180, 238), (110, 280), (78, 286)), cx, cy, ang)
    blob(b, rgb("#d8c8a8"), rgb("#4a3a2a"), 1.3pt)
    // 尾端深色卵粒列（左下）
    for j in range(0, 5) {
      let p = rot((105 + j * 12, 262 - j * 4), cx, cy, ang)
      oval(p.at(0), p.at(1), 7, 4.5, fill: rgb("#3a2a22"), sc: "#1a120e", th: 0.7pt)
    }
    // 尾部尖刺纹理
    for j in range(0, 4) {
      let p = rot((70 + j * 6, 280 - j * 2), cx, cy, ang)
      line(p.at(0), p.at(1), p.at(0) - 8, p.at(1) + 8, th: 0.8pt, col: "#4a3a2a")
    }
    // 卵黄块（黄褐色颗粒大团，占体中段）
    let y0 = rpts(((150, 226), (180, 196), (240, 172), (305, 143), (345, 132), (352, 152), (330, 172), (260, 202), (190, 234), (160, 246)), cx, cy, ang)
    blob(y0, rgb("#e2b43a"), eggsD, 1.0pt)
    for j in range(0, 70) {
      let px = 160 + calc.rem(j * 37, 175); let py = 232 - (px - 160) * 0.52 - calc.rem(j, 7) * 3
      let p = rot((px, py), cx, cy, ang)
      draw.circle(P(p.at(0), p.at(1)), radius: (1.6 + calc.rem(j, 3) * 0.4) * u, fill: rgb("#f2d05a"), stroke: none)
    }
    // 头部：眼（暗红）和前端附肢（两条白色长管向右弯曲）
    let eye = rot((345, 121), cx, cy, ang)
    draw.circle(P(eye.at(0), eye.at(1)), radius: 9 * u, fill: rgb("#8a2a22"), stroke: (paint: rgb("#2a1410"), thickness: 0.9pt))
    draw.circle(P(eye.at(0) - 2, eye.at(1) - 2), radius: 3 * u, fill: rgb("#e8b8b0"), stroke: none)
    for (dy, len) in ((-6, 150), (4, 130)) {
      let p1 = rot((360, 112 + dy), cx, cy, ang)
      let p2 = rot((360 + len * 0.5, 78 + dy), cx, cy, ang)
      let p3 = rot((360 + len * 0.8, 40 + dy), cx, cy, ang)
      let p4 = rot((360 + len, 45 + dy), cx, cy, ang)
      curve((p1, p2, p3, p4), th: 7pt, col: "#4a4a42", n: 10)
      curve((p1, p2, p3, p4), th: 4.5pt, col: "#e8e6dc", n: 10)
    }
    // 体下缘的小附肢（4 个）
    for j in range(0, 4) {
      let p = rot((150 + j * 42, 236 - j * 14), cx, cy, ang)
      line(p.at(0), p.at(1), p.at(0) + 4, p.at(1) + 26, th: 1.6pt, col: "#4a3a2a")
      feather(p.at(0) + 4, p.at(1) + 26, p.at(0) + 10, p.at(1) + 46, th: 0.7pt, col: "#4a3a2a", barbs: 4, len: 4)
    }
    T(306, 224, [幼体♀], size: 14pt, anchor: "start")
    // 红线：从椭圆右下引向中央尾内剖视
    draw.line(P(350, 190), P(618, 588), stroke: (paint: redc, thickness: 1.8pt))
  }

  // ══════════════ 4（左中，具两对长鞭的幼体）══════════════
  {
    T(88, 542, [4], size: 18pt, weight: "bold")
    // 虫体（椭圆形，密布小点）
    blob(((42, 630), (58, 602), (88, 590), (116, 600), (126, 634), (112, 664), (78, 680), (50, 666)), rgb("#cfc8bc"), rgb("#3a322a"), 1.3pt)
    // 体表斑点
    for j in range(0, 26) {
      let px = 54 + calc.rem(j * 17, 60); let py = 608 + calc.rem(j * 11, 56)
      draw.circle(P(px, py), radius: 1.7 * u, fill: rgb("#6a6258"), stroke: none)
    }
    // 两条极长的鞭状触角（向上弯曲）
    curve(((108, 606), (150, 590), (185, 540), (218, 492), (236, 468)), th: 4.5pt, col: "#3a322a", n: 12)
    curve(((108, 606), (150, 590), (185, 540), (218, 492), (236, 468)), th: 2.8pt, col: "#dedad0", n: 12)
    curve(((116, 614), (160, 620), (200, 590), (245, 550), (292, 520)), th: 4.5pt, col: "#3a322a", n: 12)
    curve(((116, 614), (160, 620), (200, 590), (245, 550), (292, 520)), th: 2.8pt, col: "#dedad0", n: 12)
    // 眼点
    draw.circle(P(92, 612), radius: 3.2 * u, fill: rgb("#2a2a22"), stroke: none)
  }

  // ══════════════ 3（左下，双角幼体）══════════════
  {
    T(170, 842, [3], size: 18pt, weight: "bold")
    // 梨形身体
    blob(((170, 920), (176, 890), (196, 872), (220, 870), (240, 886), (250, 914), (244, 944), (220, 962), (190, 958), (174, 940)), rgb("#cfc8bc"), rgb("#3a322a"), 1.3pt)
    // 顶部两角状突起
    blob(((192, 878), (188, 852), (200, 852), (208, 872), (214, 850), (226, 852), (224, 878)), rgb("#cfc8bc"), rgb("#3a322a"), 1.2pt)
    // 内部颗粒
    for j in range(0, 20) {
      let px = 184 + calc.rem(j * 13, 52); let py = 898 + calc.rem(j * 17, 52)
      draw.circle(P(px, py), radius: (2.2 + calc.rem(j, 3) * 0.8) * u, fill: rgb("#b0a89a"), stroke: (paint: rgb("#6a6258"), thickness: 0.5pt))
    }
    // 眼点
    draw.circle(P(214, 906), radius: 3.2 * u, fill: rgb("#2a2a22"), stroke: none)
    draw.circle(P(232, 912), radius: 2.6 * u, fill: rgb("#2a2a22"), stroke: none)
  }

  // ══════════════ 2 卵（红圈放大）══════════════
  {
    T(420, 934, [2], size: 18pt, weight: "bold")
    draw.circle(P(482, 990), radius: 82 * u, fill: rgb("#f4f2ee"), stroke: (paint: redc, thickness: 2.4pt))
    // 卵（长卵形，内部密布卵黄颗粒与中央胚胎红点）
    blob(((436, 986), (446, 950), (474, 932), (500, 940), (516, 966), (518, 998), (502, 1028), (474, 1042), (448, 1032), (438, 1012)), rgb("#d8d4c8"), rgb("#3a322a"), 1.3pt)
    for j in range(0, 28) {
      let px = 452 + calc.rem(j * 19, 52); let py = 958 + calc.rem(j * 23, 66)
      draw.circle(P(px, py), radius: 2.0 * u, fill: rgb("#b8b0a0"), stroke: (paint: rgb("#6a6258"), thickness: 0.5pt))
    }
    oval(482, 992, 8, 10, fill: rgb("#8a3a2e"), sc: "#3a1a14", th: 0.8pt)
    // 圆圈与尾基红色小圈的连线
    draw.line(P(560, 992), P(600, 978), stroke: (paint: redc, thickness: 1.6pt))
  }

  // ══════════════ 6 自由生活雌雄成体（右上）══════════════
  {
    T(890, 76, [6], size: 18pt, weight: "bold")
    // —— 雄性（左，细长）——
    let mx = 908; let my = 290
    // 身体：头胸部 + 分节腹部
    blob(((mx - 22, my - 92), (mx, my - 104), (mx + 22, my - 92), (mx + 26, my - 30), (mx + 18, my + 20), (mx, my + 30), (mx - 18, my + 20), (mx - 26, my - 30)), rgb("#d8c8b0"), rgb("#3a2e22"), 1.2pt)
    // 眼（红）
    draw.circle(P(mx, my - 82), radius: 7.5 * u, fill: rgb("#a83a2a"), stroke: (paint: rgb("#2a1410"), thickness: 0.8pt))
    // 第一触角（细长、弯向前上方）
    for sgn in (-1, 1) {
      curve(((mx + sgn * 10, my - 100), (mx + sgn * 22, my - 136), (mx + sgn * 26, my - 160), (mx + sgn * 16, my - 178)), th: 2.4pt, col: "#3a2e22", n: 10)
      for j in range(0, 4) { feather(mx + sgn * (22 + j * 2), my - 140 - j * 8, mx + sgn * (34 + j * 6), my - 154 - j * 9, th: 0.7pt, col: "#3a2e22", barbs: 3, len: 3) }
    }
    // 胸部游泳足（3–4 对，羽状）
    for j in range(0, 4) {
      let yy = my - 50 + j * 22
      for sgn in (-1, 1) {
        curve(((mx + sgn * 20, yy), (mx + sgn * 48, yy - 6), (mx + sgn * 62, yy + 10)), th: 1.8pt, col: "#3a2e22")
        feather(mx + sgn * 60, yy + 8, mx + sgn * 72, yy + 34, th: 0.8pt, col: "#3a2e22", barbs: 6, len: 4)
      }
    }
    // 腹部（分节，向下渐细）
    for j in range(0, 5) {
      let yy = my + 26 + j * 22
      let hw = 15 - j * 2
      blob(((mx - hw, yy), (mx, yy + 3), (mx + hw, yy), (mx + hw - 1, yy + 20), (mx, yy + 24), (mx - hw + 1, yy + 20)), rgb("#c8b498"), rgb("#3a2e22"), 1.0pt, n: 6)
      // 腹内红褐色消化道
      oval(mx, yy + 11, 5, 8, fill: rgb("#7a4a3a"), sc: "#3a2e22", th: 0.5pt)
    }
    // 尾叉与长刚毛
    for sgn in (-1, 1) {
      curve(((mx + sgn * 8, my + 134), (mx + sgn * 26, my + 158), (mx + sgn * 34, my + 186)), th: 2.0pt, col: "#3a2e22")
      feather(mx + sgn * 32, my + 180, mx + sgn * 40, my + 208, th: 0.8pt, col: "#3a2e22", barbs: 4, len: 4)
    }
    T(908, 438, [♂], size: 18pt)

    // —— 雌性（右，较大，橙红腹节）——
    let fx = 1052; let fy = 250
    blob(((fx - 34, fy - 100), (fx - 12, fy - 122), (fx + 18, fy - 118), (fx + 34, fy - 90), (fx + 36, fy - 30), (fx + 28, fy + 30), (fx, fy + 48), (fx - 28, fy + 30), (fx - 36, fy - 30)), rgb("#d8ccb8"), rgb("#3a2e22"), 1.2pt)
    // 眼
    draw.circle(P(fx - 4, fy - 100), radius: 8 * u, fill: rgb("#b03a2a"), stroke: (paint: rgb("#2a1410"), thickness: 0.8pt))
    // 触角
    for (dx, dy, L) in ((-12, -116, 46), (2, -122, 56), (16, -114, 44)) {
      curve(((fx + dx, fy + dy), (fx + dx - 10, fy + dy - L * 0.6), (fx + dx - 24, fy + dy - L)), th: 2.2pt, col: "#3a2e22", n: 8)
      feather(fx + dx - 22, fy + dy - L, fx + dx - 34, fy + dy - L - 18, th: 0.7pt, col: "#3a2e22", barbs: 3, len: 3)
    }
    // 体内卵黄（黄色颗粒团）与红色消化道
    blob(((fx - 30, fy - 56), (fx - 8, fy - 62), (fx + 6, fy - 44), (fx + 2, fy + 2), (fx - 12, fy + 22), (fx - 28, fy + 4)), rgb("#e2b43a"), eggsD, 0.9pt)
    for j in range(0, 20) { draw.circle(P(fx - 22 + calc.rem(j * 7, 20), fy - 46 + calc.rem(j * 5, 50)), radius: 1.9 * u, fill: rgb("#f2d05a"), stroke: none) }
    curve(((fx + 12, fy - 40), (fx + 16, fy + 10), (fx + 8, fy + 40)), th: 3.2pt, col: "#a8483a")
    // 胸部橙红色肌肉/腹节
    blob(((fx - 30, fy + 36), (fx + 28, fy + 36), (fx + 20, fy + 70), (fx + 8, fy + 84), (fx - 8, fy + 84), (fx - 20, fy + 70)), rgb("#d8784a"), rgb("#5a2e1a"), 1.0pt)
    // 游泳足（3 对，羽状）
    for j in range(0, 3) {
      let yy = fy + 18 + j * 22
      for sgn in (-1, 1) {
        curve(((fx + sgn * 30, yy), (fx + sgn * 62, yy - 8), (fx + sgn * 84, yy + 12)), th: 2.0pt, col: "#3a2e22")
        feather(fx + sgn * 80, yy + 8, fx + sgn * 96, yy + 36, th: 0.8pt, col: "#3a2e22", barbs: 6, len: 4)
      }
    }
    // 腹部（分节，向下）
    for j in range(0, 5) {
      let yy = fy + 82 + j * 20
      let hw = 20 - j * 2
      blob(((fx - hw, yy), (fx, yy + 3), (fx + hw, yy), (fx + hw - 1, yy + 18), (fx, yy + 22), (fx - hw + 1, yy + 18)), rgb("#b8a890"), rgb("#3a2e22"), 1.0pt, n: 6)
      // 橙红肌肉带
      line(fx - hw + 4, yy + 8, fx + hw - 4, yy + 8, th: 2.4pt, col: "#c8683a")
    }
    // 尾叉长刚毛
    for j in range(0, 4) {
      let sgn = if j < 2 { -1 } else { 1 }
      let k = calc.rem(j, 2)
      curve(((fx + sgn * 8, fy + 188), (fx + sgn * (24 + k * 14), fy + 214), (fx + sgn * (44 + k * 22), fy + 240)), th: 1.8pt, col: "#3a2e22")
      feather(fx + sgn * (42 + k * 20), fy + 236, fx + sgn * (56 + k * 24), fy + 262, th: 0.7pt, col: "#3a2e22", barbs: 4, len: 4)
    }
    T(1122, 224, [♀], size: 18pt)
  }

  // ══════════════ 7 带卵囊雌体（右下）══════════════
  {
    T(1105, 616, [7], size: 18pt, weight: "bold")
    let fx = 1158; let fy = 760
    // 头胸部（浅灰米色，纵向长椭圆）
    blob(((fx - 30, fy - 120), (fx - 8, fy - 140), (fx + 18, fy - 132), (fx + 34, fy - 100), (fx + 36, fy - 40), (fx + 28, fy + 20), (fx, fy + 38), (fx - 28, fy + 20), (fx - 36, fy - 40)), rgb("#d2ccc0"), rgb("#3a322a"), 1.3pt)
    // 眼
    draw.circle(P(fx - 2, fy - 106), radius: 8 * u, fill: rgb("#a83a2a"), stroke: (paint: rgb("#2a1410"), thickness: 0.8pt))
    // 触角（向上三根，羽状端）
    for (dx, dy, L, ex) in ((-14, -128, 50, -44), (0, -140, 64, -6), (14, -130, 52, 30)) {
      curve(((fx + dx, fy + dy), (fx + dx + (ex - dx) * 0.4, fy + dy - L * 0.6), (fx + ex, fy + dy - L)), th: 2.2pt, col: "#3a322a", n: 8)
      feather(fx + ex, fy + dy - L, fx + ex + (ex - dx) * 0.3, fy + dy - L - 20, th: 0.7pt, col: "#3a322a", barbs: 4, len: 3)
    }
    // 内部消化道（淡黄）与红褐色腺体
    curve(((fx, fy - 90), (fx + 4, fy - 30), (fx, fy + 10)), th: 7pt, col: "#e2d4a0")
    curve(((fx, fy - 90), (fx + 4, fy - 30), (fx, fy + 10)), th: 1.1pt, col: "#6a5a3a")
    for (dx, dy) in ((-16, -50), (-14, -30), (16, -40), (14, -22)) { draw.circle(P(fx + dx, fy + dy), radius: 5 * u, fill: rgb("#a8483a"), stroke: (paint: rgb("#4a1e14"), thickness: 0.6pt)) }
    // 橙红肌肉节（胸部中段）
    blob(((fx - 30, fy + 12), (fx + 30, fy + 12), (fx + 22, fy + 52), (fx + 6, fy + 66), (fx - 6, fy + 66), (fx - 22, fy + 52)), rgb("#d8844a"), rgb("#5a2e1a"), 1.0pt)
    // 游泳足（3 对，密生羽状刚毛）
    for j in range(0, 3) {
      let yy = fy + 22 + j * 24
      for sgn in (-1, 1) {
        curve(((fx + sgn * 30, yy), (fx + sgn * 60, yy - 6), (fx + sgn * 80, yy + 10)), th: 2.0pt, col: "#3a2e22")
        feather(fx + sgn * 76, yy + 6, fx + sgn * 92, yy + 36, th: 0.8pt, col: "#3a2e22", barbs: 6, len: 4)
      }
    }
    // 腹部（分节）
    for j in range(0, 4) {
      let yy = fy + 90 + j * 18
      let hw = 19 - j * 2
      blob(((fx - hw, yy), (fx, yy + 3), (fx + hw, yy), (fx + hw - 1, yy + 16), (fx, yy + 20), (fx - hw + 1, yy + 16)), rgb("#b8a890"), rgb("#3a2e22"), 1.0pt, n: 6)
      line(fx - hw + 4, yy + 7, fx + hw - 4, yy + 7, th: 2.2pt, col: "#c8683a")
    }
    // 两个大卵囊（葡萄状黄卵，下垂）
    for (ex, ey, rx, ry) in ((fx + 14, fy + 190, 26, 46), (fx - 2, fy + 240, 24, 38)) {
      blob(((ex, ey - ry), (ex + rx, ey - ry * 0.5), (ex + rx, ey + ry * 0.5), (ex, ey + ry), (ex - rx, ey + ry * 0.5), (ex - rx, ey - ry * 0.5)), rgb("#d8b05a"), rgb("#5a4a2a"), 1.2pt)
      for j in range(0, 16) {
        let a = j * 137 * 1deg; let rr = (calc.rem(j, 4) + 1) / 4.5
        draw.circle(P(ex + rx * rr * calc.cos(a) * 0.8, ey + ry * rr * calc.sin(a) * 0.8), radius: 4.2 * u, fill: rgb("#f0cc5a"), stroke: (paint: rgb("#8a6a2a"), thickness: 0.7pt))
      }
    }
    // 尾叉与刚毛
    for sgn in (-1, 1) {
      curve(((fx + sgn * 12, fy + 146), (fx + sgn * 30, fy + 170), (fx + sgn * 42, fy + 196)), th: 2.0pt, col: "#3a2e22")
      feather(fx + sgn * 40, fy + 190, fx + sgn * 52, fy + 216, th: 0.8pt, col: "#3a2e22", barbs: 4, len: 4)
    }
    T(1212, 748, [♀], size: 18pt)
    // 卵囊末端青绿小圈（由 1 号放大引出的起始标记）
    draw.circle(P(fx - 2, fy + 240), radius: 30 * u, fill: none, stroke: (paint: teal, thickness: 2.0pt))
  }

  // ══════════════ 1 无节幼体（右下青绿圆圈放大）══════════════
  {
    T(830, 878, [1], size: 18pt, weight: "bold")
    let cx = 940; let cy = 958; let r = 106
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f4f4ee"), stroke: (paint: teal, thickness: 2.4pt))
    // 身体（盾形，灰白）
    blob(((940, 884), (968, 892), (986, 930), (982, 978), (962, 1012), (940, 1022), (918, 1012), (898, 978), (894, 930), (912, 892)), rgb("#cfd0c8"), rgb("#3a3a32"), 1.2pt)
    // 眼点（一对，暗红）
    draw.circle(P(933, 918), radius: 5.5 * u, fill: rgb("#7a2a20"), stroke: none)
    draw.circle(P(947, 918), radius: 5.5 * u, fill: rgb("#7a2a20"), stroke: none)
    // 3 对羽状附肢（自身体两侧伸出）
    for j in range(0, 3) {
      let yy = 920 + j * 22
      for sgn in (-1, 1) {
        curve(((940 + sgn * 26, yy), (940 + sgn * 60, yy - 10), (940 + sgn * 92, yy + 6)), th: 2.2pt, col: "#3a3a32")
        feather(940 + sgn * 88, yy + 4, 940 + sgn * 112, yy + 26, th: 0.8pt, col: "#3a3a32", barbs: 6, len: 4)
        feather(940 + sgn * 70, yy - 6, 940 + sgn * 86, yy - 30, th: 0.7pt, col: "#3a3a32", barbs: 4, len: 3)
      }
    }
    // 内部器官（淡黄/橙色小团）与后部卵黄
    for (dx, dy, rr) in ((0, 950, 6), (-8, 962, 5), (8, 966, 5), (0, 980, 6)) { draw.circle(P(940 + dx, dy), radius: rr * u, fill: rgb("#d8b05a"), stroke: (paint: rgb("#6a5a2a"), thickness: 0.6pt)) }
    for j in range(0, 3) { draw.circle(P(930 + j * 9, 946 + j * 4), radius: 4 * u, fill: rgb("#e2c27a"), stroke: (paint: rgb("#6a5a2a"), thickness: 0.6pt)) }
    // 后端尾刺（细长）
    line(934, 1020, 930, 1046, th: 1.6pt, col: "#3a3a32")
    line(946, 1020, 950, 1046, th: 1.6pt, col: "#3a3a32")
  }

  // ══════════════ 流程箭头（按原图方向）══════════════
  // 2 → 3（红，向左）
  arrow(((395, 972), (330, 952), (250, 930), (160, 900)), redc, th: 5pt, scale: 1.3)
  // 3 → 4（红，左上）
  arrow(((180, 862), (150, 800), (108, 730), (80, 624)), redc, th: 5pt, scale: 1.3)
  // 4 → 5（红，向上）
  arrow(((74, 600), (62, 500), (62, 420), (92, 302)), redc, th: 5pt, scale: 1.3)
  // 中央 → 6（青绿，右上）
  arrow(((725, 500), (780, 440), (830, 400), (862, 372)), teal, th: 5pt, scale: 1.3)
  // 6 → 7（青绿，向下）
  arrow(((1098, 424), (1112, 490), (1125, 550), (1130, 600)), teal, th: 5pt, scale: 1.3)
  // 7 卵囊 → 1（青绿，左下弯向圆 1）
  arrow(((1118, 960), (1085, 990), (1060, 970), (1036, 946)), teal, th: 5pt, scale: 1.3)
  // 1 → 中央尾端（青绿，向左）
  arrow(((832, 960), (790, 946), (750, 940), (712, 946)), teal, th: 5pt, scale: 1.3)
})
