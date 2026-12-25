// 图 16.3 1979–2008 年球果种子总量与受侵率年际变化（双 y 轴折线图）
// 原图 1198×739 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 739
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

// 年份 1979–2008（部分年份原图无标签：2004 等）
#let years = range(1979, 2009)
// 左轴：球果种子总计（0–30000，约值）
#let total = (
  14600, 10000, 1400, 200, 6000, 3600, 17200, 24000, 13500, 11500,
  13600, 8000, 4700, 15500, 24000, 28200, 25000, 16800, 12200, 12600,
  4100, 16000, 2300, 100, 100, 2000, 2400, 10200, 700, 28600,
)
// 右轴：球果种子受侵率比例（0–1.0，空心圆）
#let prop = (
  0.08, 0.05, 0.62, 0.03, 0.10, 0.86, 0.01, 0.03, 0.24, 0.14,
  0.04, 0.26, 0.23, 0.17, 0.15, 0.01, 0.07, 0.51, 0.11, 0.28,
  0.06, 0.84, 0.01, 0.01, 0.40, 0.82, 0.01, 0.01, 0.01, 0.01,
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 148
  let x1 = 1090
  let y0 = 14
  let y1 = 662

  // 左轴 0–30000（每 5000）
  for v in range(0, 30001, step: 5000) {
    let y = y1 - (y1 - y0) * v / 30000
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 0.8pt)
    draw.content(P(x0 - 16, y), anchor: "east",
      text(size: 9pt)[#if v == 0 { "0" } else { str(v).clusters().rev().chunks(3).map(c => c.rev().join()).join(" ") }])
  }
  // 右轴 0.0–1.0（每 0.1）
  draw.line(P(x1, y0), P(x1, y1), stroke: 1pt)
  for k in range(0, 11) {
    let y = y1 - (y1 - y0) * k / 10
    draw.line(P(x1, y), P(x1 + 6, y), stroke: 0.8pt)
    draw.content(P(x1 + 14, y), anchor: "west", text(size: 9pt)[#("0." + str(k))])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt)

  let n = years.len()
  let pad = 0.6  // 两端留白（以年份间距为单位）
  let xOf(i) = x0 + (x1 - x0) * (i + pad) / (n - 1 + 2 * pad)

  // 实线：球果种子总计（实心圆）
  let pts1 = ()
  for (i, v) in total.enumerate() {
    pts1.push(P(xOf(i), y1 - (y1 - y0) * v / 30000))
  }
  draw.line(..pts1, stroke: 1.5pt + rgb("#111111"))
  for p in pts1 {
    draw.circle(p, radius: 6 * u, fill: rgb("#111111"), stroke: none)
  }

  // 虚线：受侵率比例（空心圆）
  let pts2 = ()
  for (i, v) in prop.enumerate() {
    pts2.push(P(xOf(i), y1 - (y1 - y0) * v / 1.0))
  }
  draw.line(..pts2, stroke: (paint: rgb("#111111"), thickness: 1.2pt, dash: "dashed"))
  for p in pts2 {
    draw.circle(p, radius: 6 * u, fill: white, stroke: 1.2pt + rgb("#111111"))
  }

  // 年份标签（竖排，每年；原图 2004 缺省）
  for (i, yr) in years.enumerate() {
    if yr == 2004 { continue }
    draw.content(P(xOf(i), y1 + 18), anchor: "north",
      text(size: 9pt)[#rotate(-90deg, reflow: true)[#yr]])
  }

  // 轴标题
  draw.content(P(30, (y0 + y1) / 2), anchor: "center",
    text(size: 13pt)[#rotate(-90deg, reflow: true)[球果种子总计]])
  draw.content(P(1155, (y0 + y1) / 2), anchor: "center",
    text(size: 13pt)[#rotate(-90deg, reflow: true)[球果种子受侵率比例]])
  draw.content(P(500, 420), anchor: "center", text(size: 8pt)[样地])

  // 图例（左中）
  draw.circle(P(72, 300), radius: 5 * u, fill: rgb("#111111"), stroke: none)
  draw.line(P(20, 318), P(120, 318), stroke: 1.4pt + rgb("#111111"))
  draw.content(P(12, 200), anchor: "west", text(size: 7pt)[总])
  draw.content(P(12, 175), anchor: "west", text(size: 7pt)[计])
})
