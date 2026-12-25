// Sharp 峰调用示例：21 号染色体 43.939 Mb 附近的 CTCF 峰与信号轨。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)

  // ===== 左侧黑色标签栏 =====
  draw.rect(P(0, 0), P(190, 950), fill: black, stroke: none)
  draw.content(P(95, 470), text(fill: white, size: 15.6pt, weight: "bold", rot(-90deg, reflow: true)[CTCF]), anchor: "center")
  draw.content(P(95, 690), text(fill: white, size: 15.6pt, weight: "bold", rot(-90deg, reflow: true)[Input]), anchor: "center")

  // ===== 顶栏：染色体 21 示意图 =====
  draw.content(P(198, 46), text(size: 8.1pt, fill: rgb("#555555"))[21 号染色体], anchor: "west")
  let cy = 44
  let r = 28
  draw.rect(P(408, cy - r), P(932, cy + r), radius: r, fill: white, stroke: 2pt + black)
  let bands = (
    (430, 460, rgb("#111111")), (460, 490, rgb("#e04040")), (490, 520, rgb("#111111")),
    (520, 560, rgb("#f7f7f7")), (560, 640, rgb("#111111")), (640, 660, rgb("#f7f7f7")),
    (660, 700, rgb("#555555")), (700, 740, rgb("#f7f7f7")), (740, 770, rgb("#111111")),
    (770, 800, rgb("#f7f7f7")), (800, 840, rgb("#f7f7f7")), (840, 870, rgb("#888888")),
    (870, 900, rgb("#f7f7f7")),
  )
  for (xa, xb, col) in bands {
    draw.rect(P(xa, cy - r + 3), P(xb, cy + r - 3), fill: col, stroke: none)
  }
  draw.line(P(904, 12), P(904, 76), stroke: 2.8pt + rgb("#e01010"))

  // ===== 基因组坐标轴 =====
  draw.line(P(200, 112), P(930, 112), stroke: 14pt + rgb("#c8c8c0"), mark: (end: "stealth", size: 4.3pt))
  for (x, lab, yy) in ((280, "43.9385 mb", 92), (620, "43.9395 mb", 92), (400, "43.939 mb", 140), (800, "43.94 mb", 140)) {
    draw.line(P(x, 100), P(x, 124), stroke: 1.4pt + rgb("#777777"))
    draw.content(P(x, yy), text(size: 8.1pt, fill: rgb("#555555"))[#lab], anchor: "center")
  }

  // ===== CTCF Peaks 轨 =====
  draw.rect(P(0, 150), P(190, 370), fill: black, stroke: none)
  draw.content(P(95, 260), text(fill: white, size: 15.6pt, weight: "bold")[CTCF], anchor: "center")
  draw.content(P(95, 300), text(fill: white, size: 15.6pt, weight: "bold")[Peaks], anchor: "center")
  draw.rect(P(420, 185), P(560, 250), fill: rgb("#b6dcea"), stroke: rgb("#557799"))
  draw.rect(P(560, 185), P(642, 250), fill: rgb("#b6dcea"), stroke: rgb("#557799"))
  draw.line(P(420, 185), P(420, 250), stroke: rgb("#557799"))
  draw.line(P(642, 185), P(642, 250), stroke: rgb("#557799"))

  // ===== CTCF 信号轨 =====
  draw.line(P(190, 360), P(190, 685), stroke: 2pt + white)
  for (v, lab) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500"), (2000, "2000"), (2500, "2500")) {
    let yy = 685 - v / 2600 * 300
    draw.line(P(190, yy), P(200, yy), stroke: 1.6pt + white)
    draw.content(P(208, yy), text(size: 6.0pt, fill: rgb("#f0f0f0"))[#lab], anchor: "west")
  }
  // 高斯形峰（蓝色填充），峰会略偏 43.93945
  let peak-pts = range(220).map(i => {
    let t = i / 219
    let x = 200 + t * 740
    let g = calc.exp(-calc.pow((t - 0.47) / 0.115, 2))
    let y = 660 - g * 300 - (rnd(i, 3) - 0.5) * 6
    P(x, calc.max(y, 660))
  })
  draw.line(..peak-pts, P(940, 660), close: true, fill: rgb("#0068ff"), stroke: none)
  // 底部零星小峰（点）
  for i in range(70) {
    let x = 215 + i * 10.4 + (rnd(i, 7) - 0.5) * 4
    let h = if i > 15 and i < 60 { 4 + rnd(i, 8) * 8 } else { 0 }
    draw.circle(P(x, 675 - rnd(i, 9) * 6), radius: 3.2 * u, fill: rgb("#0068ff"), stroke: none)
  }

  // ===== Input 信号轨 =====
  let input-pts = range(180).map(i => {
    let t = i / 179
    let x = 200 + t * 740
    let env = 20 + 26 * calc.exp(-calc.pow((t - 0.38) / 0.25, 2)) + 14 * calc.exp(-calc.pow((t - 0.62) / 0.18, 2))
    let h = env * (0.65 + 0.55 * rnd(i, 11)) + 4 * rnd(i, 12)
    if t < 0.03 { h = 55 * (1 - t / 0.03) + 10 }
    P(x, 950 - h * 3.5)
  })
  draw.line(..input-pts, P(940, 950), close: true, fill: rgb("#0068ff"), stroke: none)

  // 纵轴刻度（Input）
  draw.line(P(190, 700), P(190, 950), stroke: 2pt + white)
  for (v, lab) in ((20, "20"), (40, "40"), (60, "60")) {
    let yy = 950 - v * 3.5
    draw.line(P(190, yy), P(200, yy), stroke: 1.6pt + white)
    draw.content(P(208, yy), text(size: 6.0pt, fill: rgb("#f0f0f0"))[#lab], anchor: "west")
  }
})
