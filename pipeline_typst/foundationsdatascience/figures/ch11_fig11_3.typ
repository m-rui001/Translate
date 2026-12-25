// 图 11.3：左图为某函数曲线（先升后降并出现负值），右图为小波系数/残差振荡
#set page(width: 16cm, height: 5.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1563.0
#let PH = 575.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 左侧小图
#let axes(x0, y0, x1, y1, ylabels, xticks: (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100)) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.8pt)
  for (i, lab) in xticks.enumerate() {
    let x = x0 + i / 10 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 0.8pt)
    draw.content(P(x, y1 + 28), anchor: "center", text(size: 8pt)[#lab])
  }
  for (i, lab) in ylabels.enumerate() {
    let y = y1 - i / (ylabels.len() - 1) * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 8, y), stroke: 0.8pt)
    draw.line(P(x1, y), P(x1 + 8, y), stroke: 0.8pt)
    draw.content(P(x0 - 28, y), anchor: "center", text(size: 8pt)[#lab])
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图 ----------
  axes(55, 35, 620, 490, ("25", "20", "15", "10", "5", "0", "−5", "−10"))
  // 曲线：0→峰值 22 → 下降 → 谷 -6 → 回升到 0
  let left-data = (
    (0, 2), (4, 5), (8, 9), (12, 12), (16, 15), (20, 16), (24, 18), (28, 20),
    (32, 22), (34, 22), (38, 15), (42, 10), (46, 6), (48, 4), (52, 2.5), (56, 2),
    (60, 0), (64, -3), (66, -6), (68, -5), (70, -2), (74, 0), (78, 0.5), (80, 1),
    (84, 0.5), (88, 0), (92, 0), (96, 0),
  )
  let lp = left-data.map(((d) => {
    let (x, y) = d
    P(55 + x / 100 * 565, 490 - (y + 10) / 35 * 455)
  }))
  draw.line(..lp, stroke: 0.8pt + rgb("#1f3f9f"))

  // ---------- 右图 ----------
  axes(870, 35, 1435, 490, ("2", "1.5", "1", "0.5", "0", "−0.5", "−1", "−1.5"))
  draw.content(P(875, 16), anchor: "center", text(size: 9pt)[$times 10^(-18)$])

  // 振荡曲线：由 0 逐渐增强再衰减
  let osc = range(0, 201).map(i => {
    let x = i / 2.0
    let t = x / 100
    let env = 0.02 + 1.15 * calc.exp(-calc.pow((x - 66) / 22, 2))
    let y = env * calc.sin(x * 2.9) * (1 + 0.25 * calc.sin(x * 1.7))
    P(870 + t * 565, 300 - y / 1.5 * 200)
  })
  draw.line(..osc, stroke: 0.8pt + rgb("#1f3f9f"))
})
