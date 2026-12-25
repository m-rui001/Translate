// 图 8-3　频率特异性听觉皮层响应与 β 功率（CeTZ 重绘）
// A：5 个频率（450–1,000 Hz）的归一化功率时频图（灰度示意，含刺激时刻黑条）；
// B：对应的积分 β 功率轨迹（三角标记）；
// C：6 个被试（S1–S3、C1–C3）的积分 β 功率随目标间隔变化曲线；
// D：偏好间隔（preferred interval）分布柱状图。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 15cm, height: 489 / 512 * 15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 512
#let H = 489
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 灰度辅助：按 0–255 取值转换为 Typst 的 luma 0–100%
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A ═══════════
  content(P(2, 2), anchor: "north-west", text(size: 9.5pt)[A])
  // 顶部色标（-10 … 10，左黑右白）
  let n = 36
  for i in range(n) {
    let t = i / (n - 1)
    let x0 = 262 + 155 * i / n
    let x1 = 262 + 155 * (i + 1) / n
    rect(P(x0, 13), P(x1, 29), fill: g(255 * (1 - t) * 0.95 + 8), stroke: none)
  }
  rect(P(262, 13), P(417, 29), fill: none, stroke: 0.6pt + black)
  content(P(282, 11), anchor: "south", text(size: 7pt)[-10])
  content(P(340, 11), anchor: "south", text(size: 7pt)[0])
  content(P(398, 11), anchor: "south", text(size: 7pt)[10])
  content(P(340, 31), anchor: "north", text(size: 7pt)[归一化功率（Z 分数）])

  // 顶部刺激时刻灰条
  rect(P(74, 37), P(292, 43), fill: g(170), stroke: none)

  // 5 行时频图：频率标签、纵轴、刻度、刺激黑条、参考灰线
  let freqs = ("450", "550", "650", "850", "1,000")
  let row-y = (52, 81, 110, 139, 168) // 基线分别为 62/91/120/149/178
  let stim-x = (138, 151, 166, 193, 207, 220)
  for (r, fy) in row-y.enumerate() {
    line(P(74, fy - 10), P(74, fy + 10), stroke: 0.7pt + black)
    line(P(74, fy + 10), P(292, fy + 10), stroke: 0.7pt + black)
    for xt in (74, 124, 174, 224, 274) {
      line(P(xt, fy + 10), P(xt, fy + 13), stroke: 0.6pt + black)
    }
    content(P(60, fy), anchor: "east", text(size: 7.2pt)[#freqs.at(r)])
    for sx in stim-x {
      line(P(sx, fy - 8), P(sx, fy + 10), stroke: 1.6pt + black)
    }
    // 时频能量斑块（灰度示意，范围与位置对应原图，逐行略有差异）
    let seeds = ((110, -2, 6), (128, 3, 8), (168, -3, 10), (183, 2, 6), (200, -1, 8), (232, 2, 7), (256, -2, 5), (280, 1, 6))
    for (k, s) in seeds.enumerate() {
      let (sx, dy, wd) = s
      let yy = fy + dy + (if calc.rem(k + r, 2) == 0 { 2 } else { -2 })
      rect(P(sx - wd, yy - 4), P(sx + wd, yy + 4), fill: g(224 + 10 * calc.rem(k + r, 3)), stroke: none, radius: 1)
      rect(P(sx - wd * 0.5, yy - 2), P(sx + wd * 0.5, yy + 2), fill: g(202 + 8 * calc.rem(k + r, 3)), stroke: none, radius: 1)
    }
  }
  // 参考灰竖线
  line(P(180, 46), P(180, 190), stroke: 0.9pt + g(150))
  // 最下行左侧 30 / 10 刻度文字
  content(P(71, 160), anchor: "east", text(size: 5.6pt)[30])
  content(P(71, 174), anchor: "east", text(size: 5.6pt)[10])
  content(P(18, 118), anchor: "center", angle: -90deg, text(size: 8pt)[频率（Hz）])
  content(P(250, 190), anchor: "north", text(size: 7pt)[时间（每格 500 ms）])

  // ═══════════ 面板 B ═══════════
  content(P(2, 200), anchor: "north-west", text(size: 9.5pt)[B])
  rect(P(74, 225), P(292, 230), fill: g(165), stroke: none)
  let row-b = (246, 275, 303, 332, 361) // 基线 255/284/312/341/370
  let tri-x = (130, 145, 160, 176, 193, 207, 221, 240, 260, 278)
  for (r, fy) in row-b.enumerate() {
    line(P(74, fy - 9), P(74, fy + 9), stroke: 0.7pt + black)
    line(P(74, fy + 9), P(292, fy + 9), stroke: 0.7pt + black)
    for xt in (74, 124, 174, 224, 274) {
      line(P(xt, fy + 9), P(xt, fy + 12), stroke: 0.6pt + black)
    }
    content(P(60, fy), anchor: "east", text(size: 7.2pt)[#freqs.at(r)])
    // 水平灰参考线
    line(P(110, fy + 4), P(280, fy + 4), stroke: 0.7pt + g(165))
    // 黑色轨迹（小幅起伏）
    let pts = range(38).map(i => {
      let x = 76 + i * 5.8
      let env = if r == 0 { 0.15 } else if r == 1 { 1.0 } else { 1.2 }
      let w = env * (1.3 * calc.sin(i * 1.7 + r) + 0.8 * calc.sin(i * 3.1 + r * 2) + 0.5 * calc.sin(i * 0.8))
      (x, fy + 7 - calc.max(0, w) * 2.4)
    })
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + g(40))
    // 灰色三角标记
    for tx in tri-x {
      line(P(tx - 3, fy + 7), P(tx, fy + 2), P(tx + 3, fy + 7), close: true, fill: g(170), stroke: none)
    }
  }
  // 垂直虚线参考线
  line(P(180, 230), P(180, 370), stroke: 0.7pt + black, dash: "dashed")
  content(P(69, 363), anchor: "east", text(size: 5.4pt)[100])
  content(P(69, 372), anchor: "east", text(size: 5.4pt)[50])
  content(P(69, 381), anchor: "east", text(size: 5.4pt)[0])
  content(P(18, 305), anchor: "center", angle: -90deg, text(size: 7.5pt)[积分 β 功率（Z 分数）])
  content(P(250, 375), anchor: "north", text(size: 7pt)[时间（每格 500 ms）])

  // ═══════════ 面板 C ═══════════
  content(P(2, 384), anchor: "north-west", text(size: 9.5pt)[C])
  let cx0 = 74
  let cx1 = 238
  let cy0 = 467 // y=0
  let cy1 = 358 // y=100
  line(P(cx0, cy1), P(cx0, cy0), stroke: 0.7pt + black)
  line(P(cx0, cy0), P(cx1, cy0), stroke: 0.7pt + black)
  for (k, lab) in ((0, "0"), (1, "20"), (2, "40"), (3, "60"), (4, "80"), (5, "100")) {
    let yy = cy0 - (cy0 - cy1) * k / 5
    line(P(cx0 - 3, yy), P(cx0, yy), stroke: 0.6pt + black)
    content(P(cx0 - 5, yy), anchor: "east", text(size: 6.2pt)[#lab])
  }
  let xpos = (78, 106, 134, 162, 190, 212, 234)
  let xlab = ((78, "450"), (106, "550"), (134, "650"), (190, "850"), (234, "1,000"))
  for (xp, lab) in xlab {
    line(P(xp, cy0), P(xp, cy0 + 3), stroke: 0.6pt + black)
    content(P(xp, cy0 + 5), anchor: "north", text(size: 6.2pt)[#lab])
  }
  content(P(155, 482), anchor: "north", text(size: 7pt)[目标间隔（ms）])
  content(P(30, 412), anchor: "center", angle: -90deg, text(size: 7pt)[积分 β 功率（均值 ± 标准误）])

  // 曲线数据（按原图走势量取，y 为 0–100 刻度）
  let to-y(v) = cy0 - (cy0 - cy1) * v / 100
  let series = (
    (color: g(30), width: 1.6pt, vals: (0, 2, 4, 7, 10, 18, 20), err: (0, 0, 0, 0, 0, 3, 5)),
    (color: g(90), width: 1.1pt, vals: (0, 3, 6, 14, 26, 38, 40), err: (0, 0, 0, 2, 4, 5, 6)),
    (color: g(120), width: 1.1pt, vals: (0, 4, 8, 22, 38, 44, 44), err: (0, 0, 0, 3, 6, 8, 7)),
    (color: g(155), width: 1.1pt, vals: (0, 2, 6, 16, 44, 56, 47), err: (0, 0, 0, 3, 10, 6, 8)),
    (color: g(175), width: 1.1pt, vals: (0, 2, 5, 14, 30, 40, 42), err: (0, 0, 0, 2, 4, 4, 5)),
    (color: g(110), width: 1.1pt, vals: (0, 3, 5, 12, 25, 35, 37), err: (0, 0, 0, 2, 4, 5, 5)),
  )
  for s in series {
    let pts = range(7).map(i => (xpos.at(i), to-y(s.vals.at(i))))
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: s.width + s.color)
    for i in range(7) {
      let (xp, yv) = pts.at(i)
      let e = s.err.at(i)
      if e > 0 {
        let ey = (cy0 - cy1) * e / 100
        line(P(xp, yv - ey), P(xp, yv + ey), stroke: 0.6pt + g(120))
      }
      if i > 0 and i < 6 {
        circle(P(xp, yv), radius: 1.5 * u, fill: s.color, stroke: none)
      }
    }
  }
  // 图例
  let leg = (("S1", g(30)), ("S2", g(90)), ("S3", g(155)), ("C1", g(175)), ("C2", g(120)), ("C3", g(110)))
  for (k, it) in leg.enumerate() {
    let yy = 396 + k * 8.6
    line(P(252, yy), P(264, yy), stroke: 1.2pt + it.at(1))
    circle(P(258, yy), radius: 1.8 * u, fill: it.at(1), stroke: none)
    content(P(268, yy), anchor: "west", text(size: 6.8pt)[#it.at(0)])
  }

  // ═══════════ 面板 D ═══════════
  content(P(415, 2), anchor: "north-west", text(size: 9.5pt)[D])
  content(P(440, 16), anchor: "center", text(size: 8pt)[听觉])
  let dx0 = 370
  let dy0 = 238
  let dy1 = 24 // y=120
  line(P(dx0, dy1), P(dx0, dy0), stroke: 0.8pt + black)
  line(P(dx0, dy0), P(505, dy0), stroke: 0.8pt + black)
  for (k, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80"), (100, "100"), (120, "120")) {
    let yy = dy0 - (dy0 - dy1) * k / 120
    line(P(dx0 - 4, yy), P(dx0, yy), stroke: 0.6pt + black)
    content(P(dx0 - 6, yy), anchor: "east", text(size: 6.8pt)[#lab])
  }
  let dbars = ((372, 387, 219), (391, 406, 215), (411, 426, 213), (430, 446, 192), (450, 465, 42), (470, 485, 211), (489, 505, 156))
  for (a, b, tp) in dbars {
    rect(P(a, tp), P(b, dy0), fill: black, stroke: none)
  }
  for (i, lab) in ((0, "450"), (1, "550"), (2, "650"), (3, "750"), (4, "850"), (5, "950"), (6, "1,050")) {
    content(P(379.5 + i * 19.4, dy0 + 4), anchor: "north", text(size: 6.4pt)[#lab])
  }
  content(P(438, 262), anchor: "north", text(size: 7pt)[偏好间隔（ms）])
  content(P(326, 152), anchor: "center", text(size: 9pt)[β])
  content(P(345, 140), anchor: "center", angle: -90deg, text(size: 7pt)[例数])
})
