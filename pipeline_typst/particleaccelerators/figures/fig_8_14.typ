// 图 8.14  高频相位稳定性：一匝内 h=3 个周期（Δφ=6π）的 qV(t) 波形、同步相位与早晚粒子
// 原图 1358×515 px，彩色示意
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 17cm, height: 6.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt)
#let W = 1358
#let H = 515
#let u = 17 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")
#let red = rgb("#d02020")
#let mag = rgb("#b020a0")
#let green = rgb("#1b7a1b")
#let orange = rgb("#c07010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：原点 O=(155,245)
  let ox = 155
  let oy = 245
  draw.line(P(ox, oy), P(1345, oy), stroke: 1.5pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.line(P(ox, oy), P(ox, 30), stroke: 1.5pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(136, 272), anchor: "center", text(size: 12pt)[$O$])
  draw.content(P(170, 28), anchor: "center", text(size: 8.8pt)[$V(t)$])
  draw.content(P(1320, 278), anchor: "center", text(size: 8.8pt)[$omega_r f t$])
  // 三个周期的正弦波
  let T = 395
  let amp = 160
  let wave = range(0, 420).map(i => {
    let x = ox + i / 419 * 1180
    let y = oy - amp * calc.sin((x - ox) / T * 2 * calc.pi)
    P(x, y)
  })
  draw.line(..wave, stroke: (paint: blue, thickness: 1.8pt))
  // 同步相位水平线（品红）
  let ys = oy - 140
  draw.line(P(145, ys), P(1215, ys), stroke: (paint: mag, thickness: 1.5pt))
  draw.content(P(136, ys - 26), anchor: "east", text(size: 13pt)[$V sin phi_s$])
  // 六个同步相位竖虚线、束团与标签
  let xs = (225, 312, 620, 720, 1005, 1100)
  let labs = ("φ_(S,A)", "φ_(S,B)", "φ_(S,A')", "φ_(S,B')", "φ_(S,A'')", "φ_(S,B'')")
  let names = ("A", "B", "A'", "B'", "A''", "B''")
  for k in range(0, 6) {
    let x = xs.at(k)
    draw.line(P(x, oy), P(x, ys), stroke: (paint: blk, thickness: 0.9pt, dash: "dashed"))
    draw.content(P(x, ys - 28), anchor: "center", text(size: 9.3pt)[#names.at(k)])
    // 束团：红色椭圆（B 系列为斜线阴影）
    let isB = calc.rem(k, 2) == 1
    if not isB {
      draw.line(..range(0, 21).map(i => {
        let t = 2 * calc.pi * i / 20
        P(x + 28 * calc.cos(t), oy + 4 * calc.sin(t))
      }), close: true, fill: red, stroke: (paint: red, thickness: 0.8pt))
    } else {
      draw.line(..range(0, 21).map(i => {
        let t = 2 * calc.pi * i / 20
        P(x + 28 * calc.cos(t), oy + 10 * calc.sin(t))
      }), close: true, fill: rgb("#f6b0b0"), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
      for j in range(0, 7) {
        let xx = x - 22 + j * 7
        draw.line(P(xx, oy - 7), P(xx + 5, oy + 7), stroke: (paint: red, thickness: 0.5pt))
      }
    }
    draw.content(P(x, oy + 44), anchor: "center", text(size: 7.4pt)[$#labs.at(k)$])
  }
  // bunch 文字
  draw.content(P(985, 172), anchor: "center", text(size: 9.8pt, fill: red)[束团], weight: "bold")
  // 早晚粒子竖线（绿：晚到增益大；橙：早到增益小）
  draw.line(P(1050, oy), P(1050, ys), stroke: (paint: green, thickness: 1.8pt), mark: (end: "stealth", fill: green, scale: 0.5))
  draw.line(P(1000, oy - 10), P(1000, 150), stroke: (paint: orange, thickness: 1.8pt), mark: (end: "stealth", fill: orange, scale: 0.5))
  draw.content(P(968, 150), anchor: "center", text(size: 8.8pt, fill: orange)[$q$])
  // 平均能量增益
  draw.content(P(1348, 100), anchor: "east", text(size: 13pt, fill: mag, weight: "bold")[平均])
  draw.content(P(1348, 142), anchor: "east", text(size: 13pt, fill: mag, weight: "bold")[能量增益])
  // 晚到粒子文字
  draw.content(P(960, 325), anchor: "start", text(size: 9.3pt, fill: green)[晚进入粒子])
  draw.content(P(960, 360), anchor: "start", text(size: 9.3pt, fill: green)[获得更多能量])
  // 早到粒子文字
  draw.content(P(930, 432), anchor: "start", text(size: 9.3pt, fill: orange)[早进入粒子])
  draw.content(P(930, 466), anchor: "start", text(size: 9.3pt, fill: orange)[获得更少能量])
  // 一匝 h=3
  draw.content(P(610, 452), anchor: "center", text(size: 12pt)[1 圈，h=3])
  draw.line(P(165, 478), P(1250, 478), stroke: 1.3pt, mark: (start: "stealth", end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(610, 490), anchor: "center", text(size: 11pt)[$Delta phi = 6 pi$])
})
