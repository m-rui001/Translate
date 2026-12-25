// ── 图 6.12 水母寄生端足类（Hyperiidea）生活史：雌体（♀）→ 幼体（1）→ 成体（2）
// → 附着于幼水母（3）→ 自由游泳幼体（4）→ 寄生大个体水母（5）。原图 1250×1070；
// 坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.012cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1070
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.412cm), fill: white, stroke: none)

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
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2a20") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2a20", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let arrow(pts, col, th: 10pt, scale: 1.9, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#e86a64")

  // ══════════════ 端足类（侧面弯曲体形）══════════════
  // 局部坐标：头在左 (-80,0)，体节沿弧线向右下弯至尾端 (112,58)；s 缩放，deg 旋转
  let amphipod(cx, cy, deg, s, col, colD, legLen: 1.0, big: 1.0) = {
    let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, deg)
    // 身体轴线（7 节，呈弓形）
    let spine = ((-82, 4), (-62, -14), (-36, -28), (-8, -32), (20, -28), (48, -18), (72, -2), (92, 18), (106, 40), (112, 58))
    // 步足（自第 2–7 节腹面向下，3 节 + 弯爪）
    for j in range(1, 7) {
      let b = spine.at(j)
      let by = b.at(1) + 8
      let bx = b.at(0) + 2
      let p0 = pt(bx, by)
      let p1 = pt(bx - 8, by + 26 * legLen)
      let p2 = pt(bx - 20, by + 46 * legLen)
      let p3 = pt(bx - 30, by + 60 * legLen)
      let p4 = pt(bx - 42, by + 66 * legLen)
      for (p, q, w) in ((p0, p1, 3.4pt * s * big), (p1, p2, 2.9pt * s * big), (p2, p3, 2.5pt * s * big)) {
        draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(colD), thickness: w + 1.8pt * s * big))
        draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(col), thickness: w))
      }
      // 爪
      curve((p3, p4), th: 2.4pt * s * big, col: colD, n: 5)
      curve((p3, p4), th: 1.4pt * s * big, col: col, n: 5)
      // 刚毛
      draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) - 8 * s, p2.at(1) + 14 * s), stroke: (paint: C(colD), thickness: 0.9pt * s * big))
    }
    // 连续体壁（填补节间空隙，形成连续体轮廓）
    let spinePts = spine.map(q => pt(q.at(0), q.at(1) - 5))
    curve(spinePts, th: 9.0pt * s * big, col: colD, n: 6)
    curve(spinePts, th: 7.0pt * s * big, col: col, n: 6)
    // 体节（7 节，沿弓形排列的圆角甲板）
    for k in range(0, 8) {
      let a = spine.at(k); let b = spine.at(k + 1)
      let mx = (a.at(0) + b.at(0)) / 2; let my = (a.at(1) + b.at(1)) / 2
      let dx = b.at(0) - a.at(0); let dy = b.at(1) - a.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / L; let ny = dx / L
      // 每节横板：宽 22*s、厚 20*s 的胶囊（垂直于轴）
      let w = 12 * s
      let c1 = pt(mx - nx * w, my - ny * w)
      let c2 = pt(mx + nx * w, my + ny * w)
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C(colD), thickness: 9.5pt * s * big))
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C(col), thickness: 7.4pt * s * big))
      draw.line(P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: (paint: C("#f0c8a890"), thickness: 2.2pt * s * big))
    }
    // 头部（椭圆）+ 深色复眼 + 触角
    let hc = pt(-90, 6)
    draw.circle(P(hc.at(0), hc.at(1)), radius: (19 * s * big * u, 14 * s * big * u), fill: C(col), stroke: (paint: C(colD), thickness: 1.8pt * s * big))
    let ec = pt(-98, 0)
    draw.circle(P(ec.at(0), ec.at(1)), radius: 8 * s * big * u, fill: C(colD), stroke: (paint: C("#1a1410"), thickness: 0.8pt * s))
    for j in range(0, 6) { let e2 = pt(-98 + calc.rem(j * 3, 9) - 4, -4 + calc.rem(j * 5, 9)); draw.circle(P(e2.at(0), e2.at(1)), radius: 1.4 * s * u, fill: C("#6a5038"), stroke: none) }
    // 触角（向前下方）
    let a1 = pt(-104, 12); let a2 = pt(-126, 22); let a3 = pt(-138, 40)
    curve((a1, a2, a3), th: 3.0pt * s * big, col: colD, n: 6)
    curve((a1, a2, a3), th: 1.6pt * s * big, col: col, n: 6)
    let b1 = pt(-100, 16); let b2 = pt(-116, 34); let b3 = pt(-122, 54)
    curve((b1, b2, b3), th: 2.6pt * s * big, col: colD, n: 6)
    curve((b1, b2, b3), th: 1.4pt * s * big, col: col, n: 6)
    // 尾端（尾节 + 尾肢尖）
    let t0 = pt(112, 58); let t1 = pt(122, 78); let t2 = pt(128, 96)
    curve((t0, t1, t2), th: 5pt * s * big, col: colD, n: 5)
    curve((t0, t1, t2), th: 2.8pt * s * big, col: col, n: 5)
    let u0 = pt(108, 62); let u1 = pt(102, 84); let u2 = pt(96, 100)
    curve((u0, u1, u2), th: 4pt * s * big, col: colD, n: 5)
    curve((u0, u1, u2), th: 2.2pt * s * big, col: col, n: 5)
  }

  // ══════════════ 水母 ══════════════
  let jelly(cx, cy, rx, ry, nlice: 0, big: 1.0) = {
    let s = big
    // 口腕（4 条，先画在伞下）
    let arms = ((-0.30, 0.92, -0.72, 1.28, -0.92, 1.80), (-0.10, 0.95, -0.32, 1.36, -0.52, 1.90), (0.10, 0.95, 0.30, 1.36, 0.46, 1.88), (0.30, 0.90, 0.70, 1.24, 0.94, 1.74))
    for (ax, ay, bx, by, cx2, cy2) in arms {
      let p0 = (cx + ax * rx, cy + ay * ry)
      let p1 = (cx + bx * rx, cy + ay * ry + (by - ay) * ry)
      let p2 = (cx + cx2 * rx, cy + cy2 * ry)
      let p3 = (cx + (cx2 + 0.05) * rx, cy + (cy2 + 0.18) * ry)
      curve((p0, p1, p2, p3), th: 6.4pt * s, col: "#5a6a9c", n: 10)
      curve((p0, p1, p2, p3), th: 4.4pt * s, col: "#9aa8d0", n: 10)
      curve((p0, p1, p2, p3), th: 1.4pt * s, col: "#d0d8f0", n: 10)
      // 腕缘褶边
      for j in range(0, 9) {
        let t = (j + 1) / 10
        let px = p0.at(0) + (p3.at(0) - p0.at(0)) * t + 10 * calc.sin(t * 8)
        let py = p0.at(1) + (p3.at(1) - p0.at(1)) * t
        line(px - 8 * s, py, px - 16 * s, py + 6 * s, th: 1.2pt * s, col: "#6a7aa8")
        line(px + 8 * s, py, px + 16 * s, py + 6 * s, th: 1.2pt * s, col: "#6a7aa8")
      }
    }
    // 伞部（钟形，带波状缘）
    let bell = ()
    for k in range(0, 22) {
      let a = 3.14159 - k / 21 * 3.14159
      bell.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a) * (1.0 + 0.04 * calc.sin(a * 2))))
    }
    for k in range(0, 20) {
      let t = k / 19
      bell.push((cx - rx + 2 * rx * t, cy + 10 * s * calc.sin(t * 10 * 3.14159)))
    }
    blob(bell, rgb("#c4d0e4"), rgb("#5a6a90"), 1.6pt * s, n: 6)
    // 伞部内亮区
    let bel2 = ()
    for k in range(0, 18) {
      let a = 3.14159 - k / 17 * 3.14159
      bel2.push((cx + rx * 0.78 * calc.cos(a), cy - ry * 0.78 * calc.sin(a) - 6 * s))
    }
    for k in range(0, 16) {
      let t = k / 15
      bel2.push((cx - rx * 0.78 + 2 * rx * 0.78 * t, cy - 8 * s + 5 * s * calc.sin(t * 8 * 3.14159)))
    }
    blob(bel2, rgb("#e8eef8"), rgb("#e8eef800"), 0.2pt, n: 6)
    // 放射管（自伞顶向伞缘）
    for k in range(0, 11) {
      let t = k / 10
      let ex = cx - rx * 0.9 + 2 * rx * 0.9 * t
      let ey = cy + 4 * s * calc.sin(t * 10 * 3.14159)
      let mx = cx + (ex - cx) * 0.55
      let my = cy - ry * 0.55 + (ey - (cy - ry * 0.55)) * 0.25
      curve(((cx, cy - ry * 0.86), (mx, my), (ex, ey)), th: 1.3pt * s, col: "#8a9abe", n: 8)
    }
    // 生殖腺（4 个深蓝色马蹄形）
    for (gx, gy, ga) in ((-0.4, -0.25, 20), (-0.08, -0.38, -15), (0.28, -0.32, 15), (0.05, -0.05, 5)) {
      let c1 = (cx + gx * rx, cy + gy * ry)
      let rr = 0.2 * rx
      let pts = ()
      for k in range(0, 12) {
        let a = (ga + 40 + k * 24) * 1deg
        let p = rot((c1.at(0) + rr * calc.cos(a), c1.at(1) + rr * calc.sin(a)), c1.at(0), c1.at(1), 0)
        pts.push(p)
      }
      curve(pts, th: 5.5pt * s, col: "#3a4a86", n: 8)
      curve(pts, th: 2.6pt * s, col: "#6a78b0", n: 8)
    }
    // 伞缘细触手（短须状）
    for j in range(0, 26) {
      let t = j / 25
      let px = cx - rx + 2 * rx * t
      let py = cy + 10 * s * calc.sin(t * 10 * 3.14159) + 8 * s
      if px < cx + rx * 0.96 {
        line(px, py, px + 3 * s * calc.sin(j * 1.3), py + 14 * s, th: 1.1pt * s, col: "#8a98b8")
      }
    }
    // 附着的橙红色端足类（可选）
    if nlice > 0 {
      for (lx, ly, la) in ((cx - 0.32 * rx, cy - 0.42 * ry, -18), (cx + 0.02 * rx, cy - 0.38 * ry, 28)) {
        amphipod(lx, ly, la, 0.42 * s, rgb("#e07848"), rgb("#7e3418"), legLen: 0.9, big: 0.9)
      }
    }
  }

  // ══════════════ 5 大个体水母（左上/左中）及附着的两只成体 ══════════════
  {
    T(70, 300, [5], size: 19pt, weight: "bold")
    jelly(192, 482, 184, 150, nlice: 1, big: 1.0)
    // 水母伞面上两只较大的橙红端足类（成体）
    amphipod(162, 372, -22, 0.72, rgb("#e07848"), rgb("#7e3418"), legLen: 0.9, big: 1.0)
    amphipod(212, 360, 32, 0.62, rgb("#e07848"), rgb("#7e3418"), legLen: 0.9, big: 1.0)
    // 5 → 1 的粗青色箭头（左侧向上）
    arrow(((120, 648), (160, 760), (190, 810), (176, 852)), teal, th: 6pt, scale: 1.5)
  }

  // ══════════════ 3 幼水母（右中下，两只）与附着幼体 ══════════════
  {
    T(740, 752, [3], size: 19pt, weight: "bold")
    jelly(696, 792, 74, 58, nlice: 0, big: 0.5)
    // 小水母上的幼体（淡黄）
    amphipod(682, 786, -20, 0.26, rgb("#e0c080"), rgb("#8a6a38"), legLen: 0.9, big: 1.0)
    amphipod(706, 776, 15, 0.22, rgb("#e0c080"), rgb("#8a6a38"), legLen: 0.9, big: 1.0)
    jelly(820, 742, 56, 44, nlice: 0, big: 0.38)
    // 大一点的幼水母（右下，红圈标示附着于口腕处）
    jelly(850, 896, 108, 86, nlice: 0, big: 0.68)
    // 口腕间的幼体
    amphipod(806, 952, -18, 0.32, rgb("#e0c080"), rgb("#8a6a38"), legLen: 1.0, big: 1.0)
    amphipod(838, 960, 24, 0.30, rgb("#e0c080"), rgb("#8a6a38"), legLen: 1.0, big: 1.0)
    // 红圈（标示附着部位）与连向 2 号红圈的引线
    draw.circle(P(824, 962), radius: 44 * u, fill: none, stroke: (paint: redc, thickness: 3.0pt))
    draw.line(P(856, 928), P(1010, 696), stroke: (paint: redc, thickness: 2.6pt))
  }

  // ══════════════ 4 自由游泳的幼体（左下，两只黄褐色）══════════════
  {
    T(254, 884, [4], size: 19pt, weight: "bold")
    amphipod(374, 900, 22, 0.58, rgb("#d8a860"), rgb("#7e5a28"), legLen: 1.0, big: 1.02)
    amphipod(332, 978, 4, 0.60, rgb("#d8a860"), rgb("#7e5a28"), legLen: 1.0, big: 1.02)
    T(500, 1060, [幼体], size: 13pt)
    // 4 → 5 粗青色箭头（向上）
    arrow(((180, 850), (152, 774), (148, 706), (166, 646)), teal, th: 6pt, scale: 1.5)
  }

  // ══════════════ 顶部雌成体（♀，橙红色，带育儿囊与幼体）══════════════
  {
    T(506, 46, [♀], size: 22pt)
    amphipod(330, 200, 10, 1.95, rgb("#d86a3a"), rgb("#7e2e14"), legLen: 0.52, big: 1.0)
    // 育儿囊（腹面卵块，橙色颗粒）
    for j in range(0, 30) {
      let px = 340 + calc.rem(j * 13, 140); let py = 300 + calc.rem(j * 7, 24)
      draw.circle(P(px, py), radius: 5.2 * u, fill: rgb("#e8a070"), stroke: (paint: rgb("#8a4a24"), thickness: 0.8pt))
    }
    // 育儿囊末端的小圈（内有两幼体）与连向 1 号的青绿线
    draw.line(P(540, 240), P(680, 200), stroke: (paint: teal, thickness: 2.8pt))
    draw.circle(P(502, 266), radius: 36 * u, fill: rgb("#f4f8f6"), stroke: (paint: teal, thickness: 2.6pt))
    amphipod(496, 260, 35, 0.26, rgb("#e0c0a0"), rgb("#8a6a4a"), legLen: 0.9, big: 1.0)
    amphipod(512, 272, -15, 0.24, rgb("#e0c0a0"), rgb("#8a6a4a"), legLen: 0.9, big: 1.0)
  }

  // ══════════════ 1 幼体（右上青绿圆圈，4 只）══════════════
  {
    T(680, 62, [1], size: 19pt, weight: "bold")
    draw.circle(P(832, 178), radius: 140 * u, fill: rgb("#f4faf8"), stroke: (paint: teal, thickness: 3.2pt))
    amphipod(790, 132, -22, 0.38, rgb("#e2c4b0"), rgb("#8a6a58"), legLen: 0.95, big: 1.0)
    amphipod(900, 142, 18, 0.36, rgb("#e2c4b0"), rgb("#8a6a58"), legLen: 0.95, big: 1.0)
    amphipod(806, 224, 4, 0.38, rgb("#e2c4b0"), rgb("#8a6a58"), legLen: 0.95, big: 1.0)
    amphipod(900, 230, -12, 0.36, rgb("#e2c4b0"), rgb("#8a6a58"), legLen: 0.95, big: 1.0)
  }

  // ══════════════ 2 成体（右中红圆圈，4 只）══════════════
  {
    T(870, 400, [2], size: 19pt, weight: "bold")
    draw.circle(P(1058, 530), radius: 174 * u, fill: rgb("#faf6f4"), stroke: (paint: redc, thickness: 3.4pt))
    amphipod(986, 462, -16, 0.50, rgb("#e0c0a8"), rgb("#8a6a50"), legLen: 1.0, big: 1.0)
    amphipod(1106, 522, 30, 0.48, rgb("#e0c0a8"), rgb("#8a6a50"), legLen: 1.0, big: 1.0)
    amphipod(954, 578, -28, 0.48, rgb("#e0c0a8"), rgb("#8a6a50"), legLen: 1.0, big: 1.0)
    amphipod(1036, 624, 20, 0.48, rgb("#e0c0a8"), rgb("#8a6a50"), legLen: 1.0, big: 1.0)
  }

  // ══════════════ 流程箭头（粗青色，按原图方向）══════════════
  arrow(((1058, 130), (1100, 170), (1140, 224), (1162, 292)), teal, th: 6pt, scale: 1.5)
  arrow(((1142, 760), (1108, 824), (1080, 880), (1034, 928)), teal, th: 6pt, scale: 1.5)
  arrow(((690, 1004), (640, 1020), (580, 1026), (506, 1034)), teal, th: 6pt, scale: 1.5)
})
