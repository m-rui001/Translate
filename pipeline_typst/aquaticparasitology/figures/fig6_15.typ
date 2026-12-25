// ── 图 6.15 颚水虱（Gnathiidae，等足类）生活史：1 幼体（Z1–Z3）寄生鱼类（2）
// → 3 饱食幼体（P1–P3）→ 4 在珊瑚/海绵间蜕皮 → 5 雌雄成体（♀/♂）。原图 1250×1090；
// 坐标沿用原图像素（左上原点）。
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
  let arrow(pts, col, th: 9pt, scale: 1.7, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#e86a64")
  let edge = rgb("#3a2e22")

  // ══════════════ 宿主岩鱼（Sebastes，顶部三尾）══════════════
  let rockfish(cx, cy, s, flip: 1) = {
    let f = (x, y) => (cx + x * s * flip, cy + y * s)
    let fp = (x, y) => { let q = f(x, y); P(q.at(0), q.at(1)) }
    // 尾鳍（右侧）
    let tail = (f(195, -18), f(225, -36), f(232, -10), f(238, 20), f(224, 44), f(208, 30), f(192, 18))
    draw.line(close: true, fill: rgb("#d88a50"), stroke: (paint: rgb("#6a3a1e"), thickness: 1.2pt * s), ..tail.map(p => P(p.at(0), p.at(1))))
    for j in range(0, 9) { let a = f(196, -12 + j * 4); let b = f(228, -30 + j * 8); line(a.at(0), a.at(1), b.at(0), b.at(1), th: 0.8pt, col: "#8a4a24") }
    // 臀鳍
    let anal = (f(120, 42), f(150, 70), f(170, 74), f(182, 50), f(176, 30), f(140, 32))
    draw.line(close: true, fill: rgb("#e0a058"), stroke: (paint: rgb("#6a3a1e"), thickness: 1.1pt * s), ..anal.map(p => P(p.at(0), p.at(1))))
    // 腹鳍
    let pelv = (f(30, 42), f(20, 66), f(30, 78), f(44, 62), f(56, 42))
    draw.line(close: true, fill: rgb("#e8a860"), stroke: (paint: rgb("#6a3a1e"), thickness: 1.0pt * s), ..pelv.map(p => P(p.at(0), p.at(1))))
    // 背鳍（长列橙色鳍棘，沿背缘）
    let dp = ()
    for j in range(0, 22) {
      let bx = -10 + j * 8.6
      let by = -32 + 24 * calc.sin((j / 21) * 3.14) - (if j > 16 { (j - 16) * 2.2 } else { 0 })
      let hh = 30 - 8 * calc.sin((j / 21) * 3.14) + (if j < 4 { (4 - j) * 4 } else { 0 })
      dp.push(f(bx, by))
      dp.push(f(bx + 2.5, by - hh))
    }
    dp.push(f(192, 12)); dp.push(f(160, -4)); dp.push(f(100, -8)); dp.push(f(40, -12)); dp.push(f(0, -20)); dp.push(f(-10, -32))
    draw.line(close: true, fill: rgb("#e8a058"), stroke: (paint: rgb("#7a4420"), thickness: 1.2pt * s), ..dp.map(p => P(p.at(0), p.at(1))))
    // 背鳍鳍棘（细刺）
    for j in range(0, 21) {
      let bx = -8 + j * 8.6
      let by = -30 + 24 * calc.sin((j / 21) * 3.14) - (if j > 16 { (j - 16) * 2.2 } else { 0 })
      let hh = 30 - 8 * calc.sin((j / 21) * 3.14) + (if j < 4 { (4 - j) * 5 } else { 0 })
      let a = f(bx, by); let b = f(bx + 4, by - hh)
      line(a.at(0), a.at(1), b.at(0), b.at(1), th: 1.3pt * s, col: "#7a4420")
    }
    // 躯干（粉褐底 + 深褐大斑）
    let body = (f(-62, -10), f(-52, -26), f(-32, -34), f(-12, -38), f(20, -36), f(60, -34), f(100, -30), f(140, -24), f(172, -14), f(192, 2), f(198, 16), f(190, 28), f(170, 36), f(140, 42), f(100, 46), f(60, 46), f(20, 44), f(-14, 40), f(-40, 34), f(-58, 24), f(-66, 10))
    draw.line(close: true, fill: rgb("#d8b49c"), stroke: (paint: rgb("#3a2e22"), thickness: 1.5pt * s), ..body.map(p => P(p.at(0), p.at(1))))
    // 背部深色区
    let backp = (f(-56, -12), f(-30, -32), f(20, -36), f(100, -30), f(172, -14), f(190, 2), f(160, 6), f(110, -2), f(50, -4), f(0, -6), f(-36, 0))
    draw.line(close: true, fill: rgb("#8a5a46"), stroke: none, ..backp.map(p => P(p.at(0), p.at(1))))
    // 体侧大暗斑（不规则块，沿侧线上方）
    for (bx, by, rx, ry) in ((20, -16, 14, 11), (58, -22, 18, 12), (96, -18, 16, 12), (128, -8, 14, 10), (150, 2, 10, 8), (-18, 2, 9, 8)) {
      let q = f(bx, by)
      draw.circle(P(q.at(0), q.at(1)), radius: (rx * s * u, ry * s * u), fill: rgb("#5a3828"), stroke: none)
    }
    // 橙色小斑点与白色斑点
    for j in range(0, 20) {
      let q = f(-48 + calc.rem(j * 17, 210), 8 + calc.rem(j * 13, 32))
      draw.circle(P(q.at(0), q.at(1)), radius: (3.6 + calc.rem(j, 3)) * u * s, fill: if calc.rem(j, 4) == 0 { rgb("#e87830") } else { rgb("#f0d8b0") }, stroke: none)
    }
    // 腹部亮色
    let belp = (f(-52, 24), f(-10, 40), f(60, 45), f(140, 41), f(184, 30), f(170, 34), f(120, 36), f(50, 34), f(-10, 26))
    draw.line(close: true, fill: rgb("#ecd0b4"), stroke: none, ..belp.map(p => P(p.at(0), p.at(1))))
    // 鳃盖弧线
    let g1 = f(-46, -18); let g2 = f(-50, 6); let g3 = f(-44, 24); let g4 = f(-28, 32)
    curve((g1, g2, g3, g4), th: 1.8pt * s, col: "#3a2e22", n: 8)
    // 胸鳍（大，橙黄色扇形，位于鳃盖后）
    let pect = (f(-34, 4), f(-8, -6), f(20, 8), f(34, 30), f(26, 48), f(6, 46), f(-14, 32), f(-30, 20))
    draw.line(close: true, fill: rgb("#e8a050"), stroke: (paint: rgb("#5a321a"), thickness: 1.3pt * s), ..pect.map(p => P(p.at(0), p.at(1))))
    for j in range(0, 8) { let a = f(-30, 8 + j * 2); let b = f(28 - j * 2, 22 + j * 4); line(a.at(0), a.at(1), b.at(0), b.at(1), th: 1.0pt * s, col: "#8a4a20") }
    // 侧线
    let ll = (f(-30, 12), f(40, 4), f(110, 6), f(180, 10))
    curve(ll, th: 1.0pt * s, col: "#8a6a50", n: 8)
    // 眼（大，金褐虹膜 + 黑瞳）
    let ey = f(-48, -6)
    draw.circle(P(ey.at(0), ey.at(1)), radius: 10 * s * u, fill: rgb("#c8a868"), stroke: (paint: rgb("#3a2e22"), thickness: 1.4pt * s))
    draw.circle(P(ey.at(0) + 2 * s, ey.at(1)), radius: 6 * s * u, fill: rgb("#1a1814"), stroke: none)
    draw.circle(P(ey.at(0) - 2 * s, ey.at(1) - 3 * s), radius: 2.6 * s * u, fill: rgb("#f0ecd8"), stroke: none)
    // 口（端位，微张）
    let m1 = f(-66, 8); let m2 = f(-56, 14); let m3 = f(-44, 18); let m4 = f(-32, 16)
    curve((m1, m2, m3, m4), th: 2.0pt * s, col: "#3a2e22", n: 6)
    curve((f(-58, 4), f(-50, 10), f(-38, 12)), th: 1.2pt * s, col: "#8a6a50", n: 6)
  }
  {
    T(186, 112, [2], size: 19pt, weight: "bold")
    rockfish(568, 160, 1.48, flip: 1)
    rockfish(1000, 68, 0.56, flip: 1)
    rockfish(1078, 184, 0.62, flip: -1)
    // 红箭头：1 框 → 鱼（3 支）
    arrow(((120, 382), (90, 320), (100, 264), (140, 214)), redc, th: 10pt, scale: 1.8)
    arrow(((282, 388), (286, 336), (296, 292), (322, 242)), redc, th: 10pt, scale: 1.8)
    arrow(((462, 386), (458, 334), (464, 292), (484, 246)), redc, th: 10pt, scale: 1.8)
    // 青绿箭头：鱼 → 3 框（3 支）
    arrow(((720, 242), (746, 300), (770, 344), (790, 388)), teal, th: 9pt, scale: 1.7)
    arrow(((926, 190), (960, 250), (980, 300), (986, 356)), teal, th: 9pt, scale: 1.7)
    arrow(((1148, 200), (1170, 264), (1180, 322), (1178, 384)), teal, th: 9pt, scale: 1.7)
  }

    // 饱食幼体（praniza）：前部细长头胸，后部膨大成卵形腹，背眼，步足
    let praniza(cx, cy, s, abCol, abD, ang: 0, dark: false) = {
      let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, ang)
      // 步足（3 对，细，位于前部）
      for k in range(0, 3) {
        let ly = -10 + k * 14
        for sgn in (-1, 1) {
          let a = pt(sgn * 12, ly); let b = pt(sgn * 28, ly - 2); let c = pt(sgn * 36, ly + 12)
          line(a.at(0), a.at(1), b.at(0), b.at(1), th: 3.0pt * s, col: "#7a6a50")
          line(b.at(0), b.at(1), c.at(0), c.at(1), th: 2.6pt * s, col: "#7a6a50")
        }
      }
      // 膨大的腹部（卵形，占体后 2/3）
      let ab = ()
      for k in range(0, 20) { let a = k / 20 * 6.2832; ab.push(pt(38 * calc.cos(a), 28 + 46 * calc.sin(a))) }
      blob(ab, abCol, abD, 1.5pt * s, n: 8)
      // 腹部高光/内部暗影
      let hl = ()
      for k in range(0, 12) { let a = k / 12 * 6.2832; hl.push(pt(18 * calc.cos(a), 22 + 24 * calc.sin(a))) }
      blob(hl, if dark { rgb("#c87860") } else { rgb("#f0e4c8") }, rgb("#00000000"), 0.2pt, n: 6)
      // 前部（头胸部，细长 4 节）
      for k in range(0, 4) {
        let yy = -42 + k * 13
        blob((pt(-14, yy), pt(0, yy - 4), pt(14, yy), pt(14, yy + 11), pt(0, yy + 14), pt(-14, yy + 11)), rgb("#d8c8b0"), rgb("#6a5a44"), 1.2pt * s, n: 6)
      }
      // 头 + 大眼 + 触角
      let hc = pt(0, -52)
      draw.circle(P(hc.at(0), hc.at(1)), radius: 10 * s * u, fill: rgb("#d8c8b0"), stroke: (paint: rgb("#5a4a36"), thickness: 1.2pt * s))
      for sgn in (-1, 1) {
        let e = pt(sgn * 7, -56)
        draw.circle(P(e.at(0), e.at(1)), radius: 6 * s * u, fill: rgb("#2a241c"), stroke: none)
        let a0 = pt(sgn * 8, -62); let a1 = pt(sgn * 22, -74); let a2 = pt(sgn * 30, -86)
        curve((a0, a1, a2), th: 2.4pt * s, col: "#5a4a36", n: 5)
      }
      // 尾部小突起
      let t0 = pt(0, 74)
      blob((pt(-6, 68), pt(6, 68), pt(4, 82), pt(0, 88), pt(-4, 82)), rgb("#c8b498"), rgb("#6a5a44"), 1.1pt * s, n: 6)
    }
  // ══════════════ 1 框：Z1/Z2/Z3 幼体（左上框）══════════════
  {
    draw.rect(P(6, 396), P(600, 606), fill: none, stroke: (paint: rgb("#b8b8b8"), thickness: 2.4pt))
    T(34, 420, [1], size: 19pt, weight: "bold")
    // 幼体（zuphea）：细长，7 节，3 对步足，头大眼黑，触角
    let zup(cx, cy, s, col, colD, ang: 0) = {
      let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, ang)
      // 3 对步足
      for k in range(0, 3) {
        let ly = -30 + k * 18
        for sgn in (-1, 1) {
          let a = pt(sgn * 14, ly); let b = pt(sgn * 32, ly - 4); let c = pt(sgn * 42, ly + 12); let d = pt(sgn * 36, ly + 24)
          line(a.at(0), a.at(1), b.at(0), b.at(1), th: 3.6pt * s, col: colD); line(b.at(0), b.at(1), c.at(0), c.at(1), th: 3.2pt * s, col: colD)
          line(c.at(0), c.at(1), d.at(0), d.at(1), th: 2.6pt * s, col: colD)
          line(a.at(0), a.at(1), b.at(0), b.at(1), th: 2.2pt * s, col: col); line(b.at(0), b.at(1), c.at(0), c.at(1), th: 1.8pt * s, col: col)
        }
      }
      // 体节（7 节，沿纵轴）
      for k in range(0, 7) {
        let yy = -40 + k * 13
        let hw = 16 + 4 * calc.sin(k / 6 * 3.14)
        blob((pt(-hw, yy), pt(0, yy - 4), pt(hw, yy), pt(hw, yy + 11), pt(0, yy + 14), pt(-hw, yy + 11)), col, colD, 1.0pt * s, n: 6)
      }
      // 头 + 眼 + 触角
      let hc = pt(0, -54)
      draw.circle(P(hc.at(0), hc.at(1)), radius: 9 * s * u, fill: C(col), stroke: (paint: C(colD), thickness: 1.0pt * s))
      for sgn in (-1, 1) {
        let e = pt(sgn * 5, -56)
        draw.circle(P(e.at(0), e.at(1)), radius: 5 * s * u, fill: rgb("#2a241c"), stroke: none)
        let a0 = pt(sgn * 8, -62); let a1 = pt(sgn * 20, -76); let a2 = pt(sgn * 26, -90)
        curve((a0, a1, a2), th: 2.4pt * s, col: colD, n: 5)
      }
      // 尾叉
      let t0 = pt(0, 53); let t1 = pt(-8, 70); let t2 = pt(8, 70)
      curve((t0, t1), th: 3.2pt * s, col: colD, n: 4); curve((t0, t2), th: 3.2pt * s, col: colD, n: 4)
    }
    zup(92, 496, 0.88, rgb("#d8d0c4"), rgb("#6a6254"), ang: 4)
    zup(268, 500, 0.84, rgb("#d8d0c4"), rgb("#6a6254"), ang: 28)
    zup(492, 494, 0.98, rgb("#d8d0c4"), rgb("#6a6254"), ang: 8)
    T(112, 578, [Z1], size: 15pt, weight: "bold")
    T(290, 584, [Z2], size: 15pt, weight: "bold")
    T(548, 590, [Z3], size: 15pt, weight: "bold")
  }

  // ══════════════ 3 框：P1/P2/P3 饱食幼体 ══════════════
  {
    draw.rect(P(712, 396), P(1248, 606), fill: none, stroke: (paint: rgb("#b8b8b8"), thickness: 2.4pt))
    T(732, 420, [3], size: 19pt, weight: "bold")
    praniza(772, 492, 0.76, rgb("#e0b860"), rgb("#8a6420"), ang: 8, dark: false)
    praniza(990, 494, 0.78, rgb("#a84034"), rgb("#5a1e18"), ang: 38, dark: true)
    praniza(1170, 494, 0.80, rgb("#c8c0b8"), rgb("#6a6258"), ang: -6, dark: false)
    T(822, 578, [P1], size: 15pt, weight: "bold")
    T(950, 578, [P2], size: 15pt, weight: "bold")
    T(1170, 584, [P3], size: 15pt, weight: "bold")
    // 3 框 → 4（青绿箭头 3 支）
    arrow(((778, 618), (760, 676), (740, 724), (722, 764)), teal, th: 9pt, scale: 1.7)
    arrow(((950, 620), (960, 676), (960, 726), (950, 768)), teal, th: 9pt, scale: 1.7)
    arrow(((1108, 620), (1090, 680), (1058, 734), (1020, 772)), teal, th: 9pt, scale: 1.7)
  }

  // ══════════════ 4 珊瑚/海绵与幼体（底部中右）══════════════
  {
    T(592, 826, [4], size: 19pt, weight: "bold")
    // 紫色结壳海绵基底
    blob(((660, 870), (700, 800), (790, 760), (900, 770), (990, 810), (1030, 880), (1020, 980), (960, 1040), (860, 1060), (760, 1050), (690, 1000), (666, 940)), rgb("#b88ac8"), rgb("#5a3a6a"), 1.6pt)
    // 海绵表面的粉紫色斑块
    for (px, py, rx, ry) in ((760, 830, 26, 18), (840, 870, 24, 20), (930, 850, 26, 18), (790, 940, 24, 18), (900, 960, 28, 20), (980, 930, 22, 16), (860, 1010, 26, 18)) {
      draw.circle(P(px, py), radius: (rx * u, ry * u), fill: rgb("#d090d8"), stroke: (paint: rgb("#7a4a8a"), thickness: 0.8pt))
    }
    // 蓝灰色管状珊瑚（成簇，顶端黑紫色开口）
    let tubes = ((690, 900, 34, 80, -15), (740, 880, 38, 95, -5), (800, 890, 36, 90, 4), (870, 880, 38, 86, 0), (940, 900, 40, 96, 8), (1000, 920, 36, 88, 16), (720, 990, 40, 80, -8), (790, 1000, 44, 84, 0), (880, 1000, 42, 86, 4), (960, 1000, 40, 82, 12))
    for (tx, ty, rr, ll, ang) in tubes {
      let a = ang * 1deg
      let bx = tx + 0; let by = ty + ll * 0.5
      let topx = tx + ll * 0.34 * calc.sin(a); let topy = ty - ll * 0.5
      // 管体（tapered tube）
      blob(((tx - rr * 0.72, ty + ll * 0.42), (tx - rr * 0.58, ty), (topx - rr * 0.62, topy), (topx, topy - rr * 0.16), (topx + rr * 0.62, topy), (tx + rr * 0.58, ty), (tx + rr * 0.72, ty + ll * 0.42)), rgb("#6e8494"), rgb("#2e3e48"), 1.5pt, n: 8)
      // 管体纵向纹理
      curve(((tx - rr * 0.3, ty + ll * 0.35), (tx - rr * 0.2, ty), (topx - rr * 0.2, topy)), th: 0.9pt, col: "#465a68")
      curve(((tx + rr * 0.28, ty + ll * 0.35), (tx + rr * 0.2, ty), (topx + rr * 0.18, topy)), th: 0.9pt, col: "#465a68")
      // 顶端开口（深色椭圆 + 紫粉唇）
      draw.circle(P(topx, topy), radius: (rr * 0.62 * u, rr * 0.34 * u), fill: rgb("#3a2a44"), stroke: (paint: rgb("#8a5a94"), thickness: 2.0pt))
      draw.circle(P(topx, topy), radius: (rr * 0.34 * u, rr * 0.18 * u), fill: rgb("#1e1424"), stroke: none)
    }
    // 珊瑚上的 3 只饱食幼体（P 型，淡色）
    praniza(736, 934, 0.82, rgb("#d8c8b0"), rgb("#6a5a44"), ang: 22, dark: false)
    praniza(984, 966, 0.86, rgb("#d8c8b4"), rgb("#6a5a44"), ang: -28, dark: false)
    praniza(650, 1012, 0.70, rgb("#d8c8b0"), rgb("#6a5a44"), ang: 62, dark: false)
    // 4 中的青绿色圆圈（放大到 5）
    draw.circle(P(800, 862), radius: 108 * u, fill: none, stroke: (paint: teal, thickness: 3.2pt))
    // 4 → 5 青绿连接线
    draw.line(P(712, 888), P(430, 930), stroke: (paint: teal, thickness: 3.2pt))
  }

  // ══════════════ 5 雌雄成体（左下青绿圆圈）══════════════
  {
    T(42, 812, [5], size: 19pt, weight: "bold")
    draw.circle(P(232, 958), radius: 208 * u, fill: rgb("#f6fbfa"), stroke: (paint: teal, thickness: 3.6pt))
    T(250, 856, [♀], size: 22pt)
    T(328, 1064, [♂], size: 22pt)

    // 雌虫（左，背面观，灰褐色，内部消化道可见）
    let fx = 142; let fy = 946
    // 侧缘步足（5 对）
    for k in range(0, 5) {
      for sgn in (-1, 1) {
        let yy = 900 + k * 24
        let a = (fx + sgn * 46, yy); let b = (fx + sgn * 86, yy - 6); let c = (fx + sgn * 104, yy + 12); let d = (fx + sgn * 96, yy + 28)
        curve((a, b, c), th: 9pt, col: "#5a5044", n: 5)
        curve((a, b, c), th: 5.6pt, col: "#c8bca8", n: 5)
        curve((c, d), th: 5pt, col: "#5a5044", n: 5)
      }
    }
    // 体（宽卵形，分节）
    let fb = ((fx, 858), (fx + 44, 870), (fx + 70, 906), (fx + 76, 950), (fx + 66, 1004), (fx + 36, 1044), (fx, 1052), (fx - 36, 1044), (fx - 66, 1004), (fx - 76, 950), (fx - 70, 906), (fx - 44, 870))
    blob(fb, rgb("#c8bca8"), rgb("#4a4034"), 1.8pt)
    // 体节横线 + 内部暗色消化道（纵行，具盲囊）
    for k in range(0, 6) { let yy = 892 + k * 24; curve(((fx - 66 + k * 4, yy), (fx, yy + 8), (fx + 66 - k * 4, yy)), th: 1.3pt, col: "#5a5044") }
    blob(((fx - 16, 886), (fx + 16, 886), (fx + 22, 950), (fx + 14, 1000), (fx, 1012), (fx - 14, 1000), (fx - 22, 950)), rgb("#8a7a68"), rgb("#4a4034"), 1.2pt)
    for j in range(0, 6) { curve(((fx - 22, 908 + j * 16), (fx - 36, 914 + j * 16), (fx - 40, 922 + j * 16)), th: 3.2pt, col: "#8a7a68"); curve(((fx + 22, 908 + j * 16), (fx + 36, 914 + j * 16), (fx + 40, 922 + j * 16)), th: 3.2pt, col: "#8a7a68") }
    // 头 + 眼 + 触角
    draw.circle(P(fx, 866), radius: 28 * u, fill: rgb("#cdc0ac"), stroke: (paint: rgb("#4a4034"), thickness: 1.6pt))
    for sgn in (-1, 1) {
      draw.circle(P(fx + sgn * 14, 860), radius: 9 * u, fill: rgb("#2a241c"), stroke: none)
      curve(((fx + sgn * 16, 846), (fx + sgn * 40, 812), (fx + sgn * 56, 796)), th: 4.4pt, col: "#4a4034", n: 6)
      curve(((fx + sgn * 16, 846), (fx + sgn * 40, 812), (fx + sgn * 56, 796)), th: 2.4pt, col: "#c8bca8", n: 6)
    }
    // 尾叉
    for sgn in (-1, 1) { curve(((fx + sgn * 10, 1048), (fx + sgn * 26, 1078), (fx + sgn * 30, 1100)), th: 5pt, col: "#4a4034", n: 5) }

    // 雄虫（右，腹面观，乳白色，具大颚足/抱握足与长触角）
    let mx = 322; let my = 962
    for k in range(0, 5) {
      for sgn in (-1, 1) {
        let yy = 916 + k * 24
        let a = (mx + sgn * 44, yy); let b = (mx + sgn * 82, yy - 8); let c = (mx + sgn * 98, yy + 10); let d = (mx + sgn * 88, yy + 26)
        curve((a, b, c), th: 9pt, col: "#6a6050", n: 5)
        curve((a, b, c), th: 5.6pt, col: "#ece4d4", n: 5)
        curve((c, d), th: 5pt, col: "#6a6050", n: 5)
      }
    }
    // 腹部（分节，向下）
    for k in range(0, 5) {
      let yy = 986 + k * 20
      let hw = 32 - k * 5
      blob(((mx - hw, yy), (mx, yy + 4), (mx + hw, yy), (mx + hw - 1, yy + 18), (mx, yy + 22), (mx - hw + 1, yy + 18)), rgb("#e8e0d0"), rgb("#6a6050"), 1.3pt, n: 6)
    }
    // 头胸部（宽，乳白）
    blob(((mx, 882), (mx + 36, 890), (mx + 58, 920), (mx + 58, 960), (mx + 36, 982), (mx, 988), (mx - 36, 982), (mx - 58, 960), (mx - 58, 920), (mx - 36, 890)), rgb("#f0e8d8"), rgb("#6a6050"), 1.8pt)
    // 大型颚足（雄虫特征：粗壮抱握足，向前伸）
    for sgn in (-1, 1) {
      curve(((mx + sgn * 40, 918), (mx + sgn * 46, 890), (mx + sgn * 34, 864)), th: 16pt, col: "#6a6050", n: 6)
      curve(((mx + sgn * 40, 918), (mx + sgn * 46, 890), (mx + sgn * 34, 864)), th: 11pt, col: "#f0e8d8", n: 6)
      // 大爪（向内弯）
      curve(((mx + sgn * 34, 864), (mx + sgn * 18, 850), (mx + sgn * 6, 844)), th: 9pt, col: "#6a6050", n: 5)
      curve(((mx + sgn * 34, 864), (mx + sgn * 18, 850), (mx + sgn * 6, 844)), th: 5pt, col: "#e8e0d0", n: 5)
    }
    // 头 + 眼 + 触角
    draw.circle(P(mx, 892), radius: 28 * u, fill: rgb("#f0e8d8"), stroke: (paint: rgb("#6a6050"), thickness: 1.6pt))
    for sgn in (-1, 1) {
      draw.circle(P(mx + sgn * 14, 886), radius: 9 * u, fill: rgb("#2a241c"), stroke: none)
      curve(((mx + sgn * 16, 874), (mx + sgn * 44, 848), (mx + sgn * 62, 838)), th: 4.4pt, col: "#6a6050", n: 6)
      curve(((mx + sgn * 16, 874), (mx + sgn * 44, 848), (mx + sgn * 62, 838)), th: 2.4pt, col: "#f0e8d8", n: 6)
    }
    // 尾叉
    for sgn in (-1, 1) { curve(((mx + sgn * 8, 1082), (mx + sgn * 22, 1106), (mx + sgn * 26, 1124)), th: 5pt, col: "#6a6050", n: 5) }

    // 5 → 1 红色箭头（3 支，向上）
    arrow(((90, 760), (66, 706), (64, 656), (80, 610)), redc, th: 10pt, scale: 1.8)
    arrow(((272, 752), (280, 700), (284, 654), (294, 610)), redc, th: 10pt, scale: 1.8)
    arrow(((440, 768), (462, 714), (482, 666), (496, 612)), redc, th: 10pt, scale: 1.8)
  }
})
