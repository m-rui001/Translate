// Broad 峰调用示例：5.11–5.17 Mb 区域基因组坐标、基因模型与 h3k36_cov / Input 覆盖度轨。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

// 伪随机数
#let rnd(i, k) = calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
// 左栏黑色背景上的白字竖排标签
#let side-label(yc, s) = {
  draw.rect(P(0, yc - 92), P(116, yc + 92), fill: black, stroke: none)
  draw.content(P(58, yc), text(size: 9.2pt, rot(-90deg, reflow: true), fill: white)[#s], anchor: "center")
}
// 非对称三角波覆盖度“峰”
#let coverage(xa, xb, ybase, top, n, seed, col) = {
  let pts = ()
  let maxv = 0
  let vs = range(n).map(i => {
    let t = i / (n - 1)
    let env = calc.sin(calc.pi * t) + 0.3 * calc.sin(3.7 * calc.pi * t + seed)
    let v = calc.max(0, env) * (0.35 + 0.65 * rnd(i + seed * 7, seed))
    v
  })
  let mx = calc.max(..vs)
  for (i, v) in vs.enumerate() {
    let x = xa + (xb - xa) * i / (n - 1)
    let y = ybase - (ybase - top) * v / mx
    pts.push(P(x, y))
  }
  pts.push(P(xb, ybase))
  pts.push(P(xa, ybase))
  draw.line(..pts, close: true, fill: col, stroke: none)
  // 基线
  draw.line(P(xa, ybase), P(xb, ybase), stroke: 1.2pt + rgb("#333333"))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)

  // ===== 顶栏：21 号染色体示意图 =====
  draw.rect(P(0, 0), P(116, 224), fill: black, stroke: none)
  draw.content(P(148, 84), text(size: 7.4pt, fill: rgb("#555555"))[21 号染色体], anchor: "west")
  // 染色体臂（两端圆弧的带纹条）
  let cy = 78
  let r = 27
  draw.rect(P(330, cy - r), P(900, cy + r), radius: r, fill: white, stroke: 2pt + black)
  // 带纹
  let bands = (
    (368, 420, rgb("#f2d4d4")), (420, 470, rgb("#d03030")), (470, 500, rgb("#111111")),
    (500, 525, rgb("#f2d4d4")), (525, 560, rgb("#d03030")), (560, 600, rgb("#f7f7f7")),
    (600, 650, rgb("#111111")), (650, 720, rgb("#f7f7f7")), (720, 760, rgb("#111111")),
    (760, 800, rgb("#d8d8d8")), (800, 830, rgb("#f7f7f7")), (830, 870, rgb("#a8a8a8")),
    (870, 905, rgb("#f7f7f7")),
  )
  for (xa, xb, col) in bands {
    draw.rect(P(xa, cy - r + 3), P(xb, cy + r - 3), fill: col, stroke: none)
  }
  // 红色竖线标出区域
  draw.line(P(456, 20), P(456, 132), stroke: 2.8pt + rgb("#e01010"))

  // ===== 基因组坐标轴（灰条 + 刻度）=====
  draw.line(P(148, 212), P(918, 212), stroke: 9pt + rgb("#c8c8c0"), mark: (end: "stealth", size: 3.5pt))
  for (i, x) in (168, 368, 568, 768, 918).enumerate() {
    draw.line(P(x, 200), P(x, 214), stroke: 1.2pt + rgb("#888888"))
  }
  let labels = ((168, "5.11 mb", 172), (368, "5.13 mb", 172), (568, "5.15 mb", 172), (768, "5.17 mb", 172))
  for (x, s, y) in labels {
    draw.content(P(x, y), text(size: 7.4pt, fill: rgb("#444444"))[#s], anchor: "center")
  }
  for (x, s, y) in ((278, "5.12 mb", 208), (478, "5.14 mb", 208), (678, "5.16 mb", 208)) {
    draw.content(P(x, y), text(size: 7.4pt, fill: rgb("#444444"))[#s], anchor: "center")
  }

  // ===== 基因模型轨 =====
  draw.rect(P(0, 232), P(116, 404), fill: black, stroke: none)
  // ENST00000623744（右上）
  draw.content(P(546, 266), text(size: 6.7pt, fill: rgb("#444444"), weight: "bold")[ENST00000623744], anchor: "west")
  draw.rect(P(734, 252), P(760, 276), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
  draw.rect(P(810, 252), P(836, 276), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
  draw.line(P(760, 264), P(810, 264), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 2.1pt))
  // ENST00000623476（左中）
  draw.rect(P(144, 306), P(168, 330), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
  draw.rect(P(290, 306), P(306, 330), fill: white, stroke: rgb("#8a8a8a"))
  draw.rect(P(332, 306), P(346, 330), fill: white, stroke: rgb("#8a8a8a"))
  draw.rect(P(400, 306), P(410, 330), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
  draw.rect(P(414, 306), P(426, 330), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
  draw.line(P(168, 318), P(290, 318), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 2.1pt))
  draw.line(P(346, 318), P(400, 318), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 2.1pt))
  draw.line(P(426, 318), P(480, 318), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 2.1pt))
  draw.content(P(144, 292), text(size: 6.7pt, fill: rgb("#444444"), weight: "bold")[00000623476], anchor: "west")
  // ENST00000617716（下方）
  draw.content(P(250, 340), text(size: 6.7pt, fill: rgb("#444444"), weight: "bold")[ENST00000617716], anchor: "center")
  let exons = ((480, 496), (508, 520), (532, 542), (556, 566), (578, 590), (602, 618), (628, 640), (648, 662))
  for (xa, xb) in exons {
    draw.rect(P(xa, 330), P(xb, 356), fill: rgb("#f5c96a"), stroke: rgb("#8a8a8a"))
    draw.rect(P(xa + 2, 334), P(xb - 2, 352), fill: rgb("#e8c8a0"), stroke: none)
  }
  draw.line(P(496, 342), P(508, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(520, 342), P(532, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(542, 342), P(556, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(566, 342), P(578, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(590, 342), P(602, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(618, 342), P(628, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(640, 342), P(648, 342), stroke: 1.4pt + rgb("#555555"), mark: (end: "stealth", size: 1.8pt))
  draw.line(P(662, 342), P(706, 342), stroke: 1.4pt + rgb("#555555"))
  draw.rect(P(706, 330), P(714, 356), fill: white, stroke: rgb("#8a8a8a"))
  // 浅蓝色高亮区段
  draw.rect(P(414, 372), P(644, 392), fill: rgb("#bfe4f2"), stroke: rgb("#2a8ab0"))

  // ===== h3k36_cov 轨 =====
  draw.rect(P(0, 420), P(116, 652), fill: black, stroke: none)
  draw.content(P(58, 536), text(fill: white, size: 10.6pt, rot(-90deg, reflow: true)[h3k36_cov]), anchor: "center")
  draw.line(P(150, 430), P(150, 640), stroke: 1.2pt + rgb("#333333"))
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) {
    let yy = 640 - v / 70 * 200
    draw.line(P(150, yy), P(160, yy), stroke: 1.2pt + rgb("#333333"))
    draw.content(P(140, yy), text(size: 6.7pt)[#lab], anchor: "east")
  }
  coverage(160, 880, 640, 432, 150, 2, rgb("#1a73e8"))
  // ===== Input 轨 =====
  draw.rect(P(0, 662), P(116, 950), fill: black, stroke: none)
  draw.content(P(58, 806), text(fill: white, size: 10.6pt, rot(-90deg, reflow: true)[Input]), anchor: "center")
  draw.line(P(150, 672), P(150, 940), stroke: 1.2pt + rgb("#333333"))
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20")) {
    let yy = 940 - v / 22 * 260
    draw.line(P(150, yy), P(160, yy), stroke: 1.2pt + rgb("#333333"))
    draw.content(P(140, yy), text(size: 6.7pt)[#lab], anchor: "east")
  }
  coverage(160, 880, 940, 672, 120, 5, rgb("#1a73e8"))
})
