// 图 18.41　He 双激发态 (sp,2n) 的电子–KER 符合谱
// (a) 二维灰度谱图（KER vs 电子能量，灰度色标 0–500 计数）；(b) 电子能量谱（计数）；
// (c) KER 谱（计数）。十字点为实验数据，实线/点线为拟合。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 487
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 平滑插值（像素坐标）
#let smooth(pts, n: 6) = {
  let N = pts.len()
  let out = ()
  for i in range(0, N - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= N { pts.at(N - 1) } else { pts.at(i + 2) }
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f(k) = 0.5 * ((2 * p1.at(k)) + (-p0.at(k) + p2.at(k)) * t + (2 * p0.at(k) - 5 * p1.at(k) + 4 * p2.at(k) - p3.at(k)) * t2 + (-p0.at(k) + 3 * p1.at(k) - 3 * p2.at(k) + p3.at(k)) * t3)
      out.push((f(0), f(1)))
    }
  }
  out.push(pts.at(N - 1))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")

  // 椭圆点列（像素坐标）
  let ell(cx, cy, rx, ry) = {
    let pts = ()
    for k in range(0, 72) {
      let t = k * 5 * 1deg
      pts.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
    }
    pts.push((cx + rx, cy))
    pts
  }

  // ── 顶部灰度色标（0–500 计数）──
  draw.rect(P(80, 28), P(451, 49), stroke: 0.7pt + ink, fill: none)
  // 色标内灰度梯度（分段，左白右黑）
  for k in range(0, 37) {
    let x0 = 81 + k * 10
    let x1 = calc.min(450, x0 + 10.2)
    let v = 250 - k * 6.7
    draw.rect(P(x0, 29.5), P(x1, 47.5), fill: luma(calc.max(20, v)), stroke: none)
  }
  // 色标刻度分隔线
  for x in (80, 146, 210, 274, 338, 402, 451) {
    draw.line(P(x, 28), P(x, 49), stroke: 0.7pt + ink)
  }
  for (x, s) in ((84, "0"), (147, "100"), (212, "200"), (279, "300"), (343, "400"), (409, "500")) {
    draw.content(P(x, 14), text(size: 7.2pt)[#s])
  }

  // ══════════════ (a) 二维灰度谱图 ══════════════
  let aL = 80.5
  let aR = 449.5
  let aT = 62.5
  let aB = 426.5
  let aX(v) = 80.5 + v * 36.9
  let aY(c) = 424.5 - c * 30.3
  draw.rect(P(aL, aT), P(aR, aB), stroke: 0.9pt + ink, fill: none)

  // 虚线网格（仅内部浅灰）
  let grid = (paint: luma(185), thickness: 0.5pt, dash: "dotted")
  for v in (2, 4, 6, 8) {
    draw.line(P(aX(v), aT), P(aX(v), aB), stroke: grid)
  }
  for c in (2.5, 5, 7.5, 10) {
    draw.line(P(aL, aY(c)), P(aR, aY(c)), stroke: grid)
  }

  // 刻度与标注
  for k in range(0, 21) {
    let v = k * 0.5
    let len = if calc.rem(k, 4) == 0 { 9 } else { 5 }
    draw.line(P(aX(v), aB), P(aX(v), aB - len), stroke: 0.8pt + ink)
    if calc.rem(k, 4) == 0 {
      draw.content(P(aX(v), 442), text(size: 7.2pt)[#(k * 0.5)])
    }
  }
  for k in range(0, 5) {
    let c = k * 2.5
    draw.line(P(aL, aY(c)), P(aL + 9, aY(c)), stroke: 0.8pt + ink)
    let s = if k == 0 { "0" } else if k == 1 { "2.5" } else if k == 2 { "5" } else if k == 3 { "7.5" } else { "10" }
    draw.content(P(66, aY(c)), text(size: 7.2pt)[#s], anchor: "east")
  }
  // (a) 轴题
  draw.content(P(400, 462), text(size: 9pt)[KER（eV）])
  draw.content(P(22, 210), text(size: 9pt, rotate(-90deg, reflow: true)[电子能量（eV）]))
  draw.content(P(412, 92), text(size: 10pt)[(a)])

  // 上方椭圆区域内浅灰斑（示意近似）
  for (sc, g) in ((1.0, 242), (0.78, 234), (0.55, 224), (0.32, 214)) {
    draw.line(..ell(249, 121, 30 * sc, 40 * sc).map(p => P(p.at(0), p.at(1))), fill: luma(g), stroke: none)
  }
  // 椭圆轮廓
  draw.line(..ell(248, 118, 36, 54).map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + ink, close: true)
  // 椭圆区文字
  draw.content(P(287, 150), text(size: 8.6pt)[光电子], anchor: "west")
  draw.content(P(100, 348), text(size: 8.6pt)[ICD 电子], anchor: "west")

  // 插图框与其中的对角带（示意近似：灰度由浅到深）
  draw.rect(P(262, 234), P(432, 382), stroke: 0.9pt + ink, fill: none)
  let band = ((284, 264), (306, 288), (330, 310), (356, 330), (386, 350), (414, 368), (433, 380))
  for i in range(0, band.len() - 1) {
    let a = band.at(i)
    let b = band.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: luma(185 - i * 16), thickness: 2.6pt, cap: "round"))
  }
  // 插图内近底部的弱斑
  draw.line(P(404, 352), P(432, 368), stroke: (paint: luma(160), thickness: 4.5pt, cap: "round"))
  // 插图框外左下方的对角带
  draw.line(P(162, 386), P(214, 400), stroke: (paint: luma(180), thickness: 3.0pt, cap: "round"))
  draw.line(P(214, 400), P(256, 412), stroke: (paint: luma(120), thickness: 3.6pt, cap: "round"))

  // ══════════════ (b) 电子能量谱 ══════════════
  let bL = 557.5
  let bR = 919.5
  let bT = 54.5
  let bB = 420.5
  let bX(v) = 557.5 + v * 120.67
  let bY(c) = 420.5 - c * 0.4
  draw.rect(P(bL, bT), P(bR, bB), stroke: 0.9pt + ink, fill: none)
  // 刻度
  for k in range(0, 13) {
    let v = k * 0.25
    let len = if calc.rem(k, 4) == 0 { 9 } else { 5 }
    draw.line(P(bX(v), bB), P(bX(v), bB - len), stroke: 0.8pt + ink)
    if calc.rem(k, 4) == 0 {
      draw.content(P(bX(v), 440), text(size: 7.2pt)[#(k / 4)])
    }
  }
  for k in range(0, 10) {
    let c = k * 100
    let len = if calc.rem(k, 2) == 0 { 9 } else { 5 }
    draw.line(P(bL, bY(c)), P(bL + len, bY(c)), stroke: 0.8pt + ink)
    if calc.rem(k, 2) == 0 {
      draw.content(P(540, bY(c)), text(size: 7.2pt)[#c], anchor: "east")
    }
  }
  draw.content(P(822, 466), text(size: 9pt)[电子能量（eV）])
  draw.content(P(510, 225), text(size: 9pt, rotate(-90deg, reflow: true)[强度（计数）]))
  draw.content(P(885, 87), text(size: 10pt)[(b)])

  // 拟合实线
  let bc = (
    (0.02, 240), (0.06, 430), (0.10, 550), (0.16, 640), (0.24, 710), (0.33, 755),
    (0.42, 785), (0.50, 805), (0.58, 818), (0.65, 825), (0.72, 820), (0.78, 795),
    (0.84, 755), (0.90, 695), (0.96, 615), (1.02, 520), (1.08, 420), (1.14, 330),
    (1.20, 245), (1.28, 170), (1.36, 115), (1.45, 72), (1.55, 42), (1.66, 22),
    (1.80, 9), (1.95, 3),
  )
  let bcp = smooth(bc.map(p => (bX(p.at(0)), bY(p.at(1)))), n: 8)
  draw.line(..bcp.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + ink)

  // 实验十字点
  let bdata = (
    (0.05, 735), (0.10, 790), (0.16, 800), (0.21, 790), (0.26, 805), (0.31, 825),
    (0.36, 755), (0.41, 800), (0.46, 810), (0.51, 765), (0.56, 735), (0.61, 700),
    (0.66, 685), (0.71, 650), (0.76, 615), (0.80, 585), (0.86, 495), (0.90, 445),
    (0.94, 385), (0.99, 345), (1.04, 300), (1.09, 245), (1.14, 230), (1.20, 180),
    (1.27, 145), (1.34, 105), (1.42, 75), (1.50, 48), (1.60, 28), (1.72, 14), (1.85, 6),
  )
  for (v, c) in bdata {
    let x = bX(v)
    let y = bY(c)
    draw.line(P(x - 5, y), P(x + 5, y), stroke: 0.85pt + ink)
    draw.line(P(x, y - 8), P(x, y + 8), stroke: 0.85pt + ink)
  }

  // ══════════════ (c) KER 谱 ══════════════
  let cL = 1024.5
  let cR = 1368
  let cT = 58.5
  let cB = 416.5
  let cX(k) = 1024.5 + (k - 2) * 95.7
  let cY(c) = 416.5 - c * 0.3856
  draw.rect(P(cL, cT), P(cR, cB), stroke: 0.9pt + ink, fill: none)
  for k in range(0, 15) {
    let v = 2 + k * 0.25
    let len = if calc.rem(k, 4) == 0 { 9 } else { 5 }
    draw.line(P(cX(v), cB), P(cX(v), cB - len), stroke: 0.8pt + ink)
    if calc.rem(k, 4) == 0 {
      draw.content(P(cX(v), 436), text(size: 7.2pt)[#(2 + k / 4)])
    }
  }
  for k in range(0, 10) {
    let c = k * 100
    let len = if calc.rem(k, 2) == 0 { 9 } else { 5 }
    draw.line(P(cL, cY(c)), P(cL + len, cY(c)), stroke: 0.8pt + ink)
    if calc.rem(k, 2) == 0 {
      draw.content(P(1006, cY(c)), text(size: 7.2pt)[#c], anchor: "east")
    }
  }
  draw.content(P(1315, 462), text(size: 9pt)[KER（eV）])
  draw.content(P(970, 225), text(size: 9pt, rotate(-90deg, reflow: true)[强度（计数）]))
  draw.content(P(1272, 37), text(size: 7.8pt)[电子能量（eV）])
  draw.content(P(1331, 96), text(size: 10pt)[(c)])

  // 点线拟合曲线
  let cc = (
    (3.30, 0), (3.38, 12), (3.50, 38), (3.62, 75), (3.74, 130), (3.85, 210),
    (3.95, 320), (4.05, 440), (4.15, 570), (4.25, 680), (4.35, 760), (4.45, 800),
    (4.55, 835), (4.62, 840), (4.68, 830), (4.74, 800), (4.80, 750), (4.88, 660),
    (4.96, 520), (5.05, 340), (5.12, 180), (5.20, 60), (5.26, 15),
  )
  let ccp = smooth(cc.map(p => (cX(p.at(0)), cY(p.at(1)))), n: 40)
  // 点线：沿平滑曲线每 5 px 打一比圆点
  for p in ccp {
    draw.circle(P(p.at(0), p.at(1)), radius: 0.8 * u, fill: ink, stroke: none)
  }

  // 实验十字点
  let cdata = (
    (3.32, 5), (3.45, 25), (3.55, 50), (3.65, 80), (3.75, 120), (3.82, 165),
    (3.83, 191), (3.93, 235), (3.97, 302), (4.01, 370), (4.06, 400), (4.12, 432),
    (4.16, 520), (4.22, 572), (4.26, 551), (4.31, 640), (4.36, 712), (4.42, 760),
    (4.46, 790), (4.50, 738), (4.56, 800), (4.61, 815), (4.65, 830), (4.70, 815),
    (4.75, 790), (4.80, 720), (4.85, 702), (4.90, 620), (4.98, 410), (5.04, 300),
    (5.09, 160), (5.14, 70), (5.22, 20),
  )
  for (k, c) in cdata {
    let x = cX(k)
    let y = cY(c)
    draw.line(P(x - 5, y), P(x + 5, y), stroke: 0.85pt + ink)
    draw.line(P(x, y - 8), P(x, y + 8), stroke: 0.85pt + ink)
  }
})
